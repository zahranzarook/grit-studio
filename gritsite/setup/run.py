#!/usr/bin/env python3
"""./gritsite run: send one engine command to the running GritSite through the agent substrate.

  ./gritsite run --list                      list engine commands
  ./gritsite run node.update id=headline patch='{"text":"Hi"}'
  ./gritsite run page.add '{"name":"About","slug":"/about"}'
  ./gritsite run history.undo
Add --json for machine output, --revision N to require a revision.
Changes go through the MCP endpoint like any outside agent: Agents must be on in the editor, the editor's
approval settings apply, and they appear on the open canvas at once.
"""
import json
import os
import sys
import urllib.error
import urllib.request

API = os.environ.get('GRITSITE_API', 'http://127.0.0.1:' + os.environ.get('GRITSITE_PORT', '8240')).rstrip('/')


def call(path, body=None):
    headers = {'X-GritSite-Channel': 'terminal'}
    token = os.environ.get('GRITSITE_TOKEN') or os.environ.get('GRITSITE_AUTH_TOKEN')
    if token:
        headers['Authorization'] = 'Bearer ' + token
    data = None
    if body is not None:
        headers['Content-Type'] = 'application/json'
        data = json.dumps(body).encode()
    request = urllib.request.Request(API + path, data=data, headers=headers, method='POST' if data else 'GET')
    try:
        with urllib.request.urlopen(request, timeout=60) as response:
            return json.loads(response.read())
    except urllib.error.HTTPError as error:
        try:
            detail = json.loads(error.read()).get('detail', error.reason)
        except Exception:
            detail = error.reason
        raise SystemExit(f'[gritsite] {error.code}: {detail}')
    except urllib.error.URLError as error:
        raise SystemExit(f'[gritsite] GritSite is not running at {API} ({error.reason}). Start it with ./gritsite boot.')


def tool(name, arguments):
    headers = {'Content-Type': 'application/json', 'Accept': 'application/json, text/event-stream', 'MCP-Protocol-Version': '2025-11-25'}
    token = os.environ.get('GRITSITE_TOKEN') or os.environ.get('GRITSITE_AUTH_TOKEN')
    if token:
        headers['Authorization'] = 'Bearer ' + token
    data = json.dumps({'jsonrpc': '2.0', 'id': 1, 'method': 'tools/call', 'params': {'name': name, 'arguments': arguments}}).encode()
    request = urllib.request.Request(API + '/mcp', data=data, headers=headers, method='POST')
    try:
        with urllib.request.urlopen(request, timeout=150) as response:
            reply = json.loads(response.read())
    except urllib.error.HTTPError as error:
        try:
            detail = json.loads(error.read()).get('detail', error.reason)
        except Exception:
            detail = error.reason
        raise SystemExit(f'[gritsite] {error.code}: {detail}')
    except urllib.error.URLError as error:
        raise SystemExit(f'[gritsite] GritSite is not running at {API} ({error.reason}). Start it with ./gritsite boot.')
    if 'error' in reply:
        raise SystemExit(f"[gritsite] {reply['error'].get('message', 'the call failed')}")
    result = reply.get('result') or {}
    body = result.get('structuredContent')
    if body is None:
        text = next((item.get('text', '') for item in result.get('content') or [] if item.get('type') == 'text'), '')
        try:
            body = json.loads(text)
        except ValueError:
            body = {'detail': text}
    if result.get('isError'):
        raise SystemExit(f"[gritsite] {body.get('detail') or body.get('error') or body}")
    return body


def value(text):
    try:
        return json.loads(text)
    except json.JSONDecodeError:
        return text


def main(argv):
    as_json = '--json' in argv
    argv = [item for item in argv if item != '--json']
    revision = None
    if '--revision' in argv:
        index = argv.index('--revision')
        try:
            revision = int(argv[index + 1])
        except (IndexError, ValueError):
            raise SystemExit('[gritsite] --revision needs a number')
        del argv[index:index + 2]
    if not argv or argv[0] in ('-h', '--help'):
        print(__doc__.strip())
        return 0
    if argv[0] == '--list':
        summary = call('/api/substrate')
        if as_json:
            print(json.dumps(summary, indent=2))
        else:
            print(f"substrate: {summary['active']} ({len(summary['commands'])} commands)")
            for item in summary['commands']:
                print('  ' + item['id'])
        return 0
    command, rest = argv[0], argv[1:]
    params = {}
    for item in rest:
        if '=' in item and not item.lstrip().startswith('{'):
            key, _, raw = item.partition('=')
            params[key] = value(raw)
        else:
            parsed = value(item)
            if not isinstance(parsed, dict):
                raise SystemExit(f'[gritsite] parameters must be key=value pairs or one JSON object, not {item!r}')
            params.update(parsed)
    body = {'commands': [{'command': command, 'params': params}]}
    if revision is not None:
        body['expected_revision'] = revision
    state = tool('apply_commands', body)
    if as_json:
        print(json.dumps({'command': command, 'revision': state.get('revision'), 'canUndo': state.get('canUndo')}))
    else:
        print(f"[gritsite] {command} applied; revision {state.get('revision')}. One undo step in the editor.")
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
