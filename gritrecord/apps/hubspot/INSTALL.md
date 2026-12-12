# GritRecord for HubSpot

A card on Contact and Deal records (the recordings the contact watched, with links to play them, and "Send a recording"), and a "Watched a GritRecord" entry on the contact timeline whenever a known person watches.

You need the HubSpot CLI 8.4.0 or later (`hs`), a GritRecord relay reachable over HTTPS, and a HubSpot developer account.

## 1. Point the project at your relay

Replace `https://relay.example.com` with your relay's origin in `src/app/app-hsmeta.json` (redirect URL and permitted fetch URL) and in `src/app/cards/GritRecordCard.jsx` (`RELAY`).

## 2. Upload the project

```
cd apps/hubspot
(cd src/app/cards && npm install)
hs account auth
hs project upload
```

Then in HubSpot open the project, Deploy the build, and copy the app's Client ID and Client secret from the app's Auth settings.

## 3. Create the timeline event template

Event templates are created with the API against your app id (the timeline API is documented at https://developers.hubspot.com/docs/api-reference/crm-timeline-v3/guide):

```
curl -X POST -H "Content-Type: application/json" -d @timeline/watched-a-gritrecord.template.json \
  "https://api.hubapi.com/crm/v3/timeline/<APP_ID>/event-templates?hapikey=<DEVELOPER_API_KEY>"
```

The response has the template `id`. GritRecord finds the template by that `id` only, so a template made before 0.11.0 under the name "Watched a GritRecord" keeps working: keep its `id`, and rename it in HubSpot if you like.

## 4. Configure GritRecord

In GritRecord, Settings, HubSpot: enter the Client ID, the Client secret and the template `id`. Then open `https://<your relay>/apps/hubspot/connect` and approve the install. The client secret also verifies the signature of every card request (X-HubSpot-Signature-v3).

## 5. Add the card

Open a Contact or Deal, then Customize record, and add the GritRecord card to a tab.
