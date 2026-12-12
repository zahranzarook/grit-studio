/**
 * Hand-offs beyond GritCut (P-06, P-07): send an exported file to GritEncode (its `encode` tool) or to GritAudio (its
 * `gritaudio_import_audio` tool), each over its own MCP server on this computer (Streamable HTTP). Addresses come from
 * GRITENCODE_MCP_URL (default http://127.0.0.1:8270/mcp) and GRITAUDIO_MCP_URL (else GRITAUDIO_ENGINE + /mcp, default
 * http://127.0.0.1:8060/mcp); only loopback addresses are used. Open in GritCut stays the core hand-off.
 */
import { Client } from '@modelcontextprotocol/sdk/client/index.js'
import { StreamableHTTPClientTransport } from '@modelcontextprotocol/sdk/client/streamableHttp.js'
import { HandoffError } from '../../handoff/gritcut.js'
import { version } from '../../version.js'

export type Target = 'gritencode' | 'gritaudio'

export function targetUrl(target: Target, env: NodeJS.ProcessEnv = process.env): URL {
  const raw = target === 'gritencode'
    ? env.GRITENCODE_MCP_URL?.trim() || 'http://127.0.0.1:8270/mcp'
    : env.GRITAUDIO_MCP_URL?.trim() || (env.GRITAUDIO_ENGINE?.trim() ? `${env.GRITAUDIO_ENGINE.trim().replace(/\/+$/, '')}/mcp` : 'http://127.0.0.1:8060/mcp')
  const url = new URL(raw)
  if (!['127.0.0.1', 'localhost', '[::1]'].includes(url.hostname)) throw new HandoffError(`${NAME[target]}'s address ${url.host} is not on this computer`)
  return url
}

const NAME: Record<Target, string> = { gritencode: 'GritEncode', gritaudio: 'GritAudio' }

export interface SendResult { target: Target; tool: string; text: string }

/** Calls the target's tool with the exported file's absolute path. */
export async function sendTo(target: Target, file: string, env: NodeJS.ProcessEnv = process.env): Promise<SendResult> {
  const url = targetUrl(target, env)
  const client = new Client({ name: 'gritrecord', version: version() })
  const tool = target === 'gritencode' ? 'encode' : 'gritaudio_import_audio'
  const args = target === 'gritencode' ? { paths: [file], preset: 'system/youtube-1080p', wait: false } : { path: file }
  try {
    await client.connect(new StreamableHTTPClientTransport(url))
  } catch (error) {
    throw new HandoffError(`${NAME[target]} is not running (no answer at ${url.origin}): open ${NAME[target]}, then try again. ${(error as Error).message}`)
  }
  try {
    const reply = (await client.callTool({ name: tool, arguments: args })) as { content?: { type: string; text?: string }[]; isError?: boolean }
    const text = (reply.content ?? []).map((c) => c.text ?? '').join('\n').trim()
    if (reply.isError) throw new HandoffError(`${NAME[target]} refused ${tool}: ${text || 'no reason given'}`)
    return { target, tool, text }
  } catch (error) {
    if (error instanceof HandoffError) throw error
    throw new HandoffError(`${NAME[target]} did not answer ${tool}: ${(error as Error).message}`)
  } finally {
    await client.close().catch(() => undefined)
  }
}
