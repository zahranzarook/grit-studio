/**
 * The panel's backend function (Forge). The panel asks it for a GritRecord link's title and chapters; it calls the
 * GritRecord server's /apps/jira/lookup with the shared secret (Forge variables GRITRECORD_RELAY and GRITRECORD_SECRET).
 * The secret never reaches the browser. A failed lookup answers null and the panel shows the player alone.
 */
import Resolver from '@forge/resolver'
import { fetch } from '@forge/api'

const resolver = new Resolver()

resolver.define('lookup', async ({ payload }) => {
  const link = typeof payload?.link === 'string' ? payload.link : ''
  if (link === '' || link.length > 2000) return null
  const res = await fetch(`${process.env.GRITRECORD_RELAY}/apps/jira/lookup`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', Authorization: `Bearer ${process.env.GRITRECORD_SECRET}` },
    body: JSON.stringify({ link }),
  })
  return res.ok ? await res.json() : null
})

export const handler = resolver.getDefinitions()
