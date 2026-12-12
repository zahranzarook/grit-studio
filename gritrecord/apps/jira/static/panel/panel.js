/**
 * The Jira issue panel (Forge Custom UI). It reads the issue's description and comments through requestJira, finds
 * GritRecord share links, and plays each one in an iframe of the share's /e/ page (allowed by
 * permissions.external.frames in manifest.yml). Titles and chapters come from the backend function when it answers;
 * a share that hides previews shows only the player. DOM is built with createElement; nothing is parsed as HTML.
 */
import { invoke, requestJira, view } from '@forge/bridge'
import { linksInIssue } from './find-links.js'

const root = document.querySelector('[data-gritrecord-root]')

function clock(ms) {
  const s = Math.max(0, Math.round(ms / 1000))
  return `${Math.floor(s / 60)}:${String(s % 60).padStart(2, '0')}`
}

function item(link, info) {
  const box = document.createElement('div')
  box.dataset.gritrecordItem = link.id
  if (info?.preview && info.title) {
    const title = document.createElement('p')
    title.dataset.gritrecordTitle = ''
    title.textContent = info.title
    box.append(title)
  }
  const frame = document.createElement('iframe')
  frame.dataset.gritrecordFrame = ''
  frame.src = link.embed
  frame.title = info?.preview && info.title ? info.title : 'GritRecord recording'
  frame.allow = 'fullscreen; picture-in-picture'
  frame.allowFullscreen = true
  box.append(frame)
  if (info?.preview && Array.isArray(info.chapters) && info.chapters.length > 0) {
    const list = document.createElement('ul')
    list.dataset.gritrecordChapters = ''
    for (const c of info.chapters.slice(0, 12)) {
      const li = document.createElement('li')
      const a = document.createElement('a')
      a.href = `${link.view}?t=${Math.floor(c.atMs / 1000)}s`
      a.target = '_blank'
      a.rel = 'noopener noreferrer'
      a.textContent = `${clock(c.atMs)} ${c.title}`
      li.append(a)
      list.append(li)
    }
    box.append(list)
  }
  return box
}

async function json(path) {
  const res = await requestJira(path)
  return res.ok ? await res.json() : undefined
}

async function main() {
  const context = await view.getContext()
  const key = context?.extension?.issue?.key
  if (!key) return
  const [issue, comments] = await Promise.all([json(`/rest/api/3/issue/${encodeURIComponent(key)}?fields=description`), json(`/rest/api/3/issue/${encodeURIComponent(key)}/comment`)])
  const links = linksInIssue(issue, comments)
  const next = []
  for (const link of links) {
    const info = await invoke('lookup', { link: link.view }).catch(() => null)
    next.push(item(link, info))
  }
  if (next.length === 0) {
    const p = document.createElement('p')
    p.dataset.gritrecordEmpty = ''
    p.textContent = 'No GritRecord links in this issue.'
    next.push(p)
  }
  root.replaceChildren(...next)
}

main().catch(() => {
  const p = document.createElement('p')
  p.dataset.gritrecordEmpty = ''
  p.textContent = 'GritRecord could not read this issue.'
  root.replaceChildren(p)
})
