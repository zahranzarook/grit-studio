/** The demos that ship inside GritRecord: finished recordings under /demos/<id>/, opened in the player, never in the library. */
export interface Demo {
  id: string
  title: string
  line: string
  /** The demo ships viewer comments (comments.json), shown read only in the player's Comments tab. */
  comments?: boolean
}

export const DEMOS: Demo[] = [
  { id: 'gritphoto-walkthrough', title: 'A GritPhoto walkthrough, narrated', line: 'GritPhoto on the screen track, a narrator in the bubble, chapters per tool, captions and viewer comments.', comments: true },
  { id: 'gritstudio-walkthrough', title: 'A Grit Studio walkthrough, narrated', line: 'Installing and updating Grit apps with Grit Studio: screen, narrator and soundtrack each on their own track.', comments: true },
  { id: 'self-tour', title: 'A tour of GritRecord', line: 'A walkthrough an agent made with no person: chapters linked to the UI and the code.' },
  { id: 'studio-guest', title: 'A studio take with a guest', line: 'The host and a guest on this network, every camera and microphone on its own track.' },
  { id: 'podcast-episode', title: 'A podcast episode with two speakers', line: 'A short show with a host and a guest: each voice and camera on its own track, a chapter per part.' },
]

export function demoFile(id: string, file: string): string {
  return `/demos/${encodeURIComponent(id)}/${file}`
}
