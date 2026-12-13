# Security policy

## Supported versions

Security fixes go into the newest release. Please update before reporting, and
check whether the problem is still there.

| Version | Supported |
| --- | --- |
| 0.71.x (latest release) | Yes |
| Anything older | No |

## Reporting a vulnerability

**Do not open a public issue for a security problem.** Use GitHub's private
reporting instead: on the repository's **Security** tab, choose **Report a
vulnerability**. Include what you found, the steps to reproduce it, the version and
platform, and what an attacker could do with it.

You can expect an acknowledgement within a week. We will keep you informed while it
is fixed and credit you in the release notes, unless you would rather not be named.

## What counts

Grit Studio installs software on your own machine, so the things that matter most are
the ways something outside it could get in:

- **The catalogue**: getting Grit Studio to trust a catalogue that was not signed with
  a key it carries, or to accept one that was altered after signing.
- **Downloads**: anything that gets a file past its SHA-256 check, or makes Grit Studio
  fetch from an address other than https or this computer.
- **Installing, updating and rolling back**: writing outside the per-user install
  folder, or extracting an archive in a way that escapes where it should go.
- **Links and hand-offs**: a link or a web page opening something, or handing a file
  to an app, without the person agreeing.
- **Organisation policy**: getting past a policy an organisation has set.
- **Keys and tokens** kept in the system keychain or in Grit Studio's user-only key file: anything that leaks them.

Bugs that need someone to already control your machine, or to run a modified build
of Grit Studio, are ordinary bugs: please open an issue for those.

## What Grit Studio keeps and sends

Grit Studio has no account and no telemetry. It sends no usage data, no crash reports
and no identifiers anywhere. What it does send, and to whom, is below; nothing else
leaves this computer.

- **Your profile** (Preferences, Profile) is kept only on this computer.
- **The supporter code**, if you enter one, is kept in Grit Studio's preferences on
  this computer and sent only to grittech.io (`/api/supporter/check`), or to its mirror
  grittech.io when grittech.io cannot be reached, to be checked:
  when you choose Check (or Check again), and otherwise once when Grit Studio starts,
  only if Ask grittech.io what is on the way is on. The answer is kept beside it, and
  a supporter's upcoming names are shown for 7 days after the last check (or until the
  code's own end date, if sooner); after that Profile says to press Check again.
- **GitHub, if you connect it** (optional; Preferences, Profile, Connect to GitHub):
  Grit Studio signs in with GitHub's device flow, and the token GitHub gives it is kept
  in the system keychain (Keychain on macOS, Credential Manager on Windows, the Secret
  Service on Linux) under `Grit Studio GitHub`, or, on a computer with no keychain
  Grit Studio can use, in `keys-private.json` in Grit Studio's folder, a file only you
  can read (see Keys below). Profile shows who is connected from `keys.json`, which
  holds your GitHub name and never the token; the token is read only when sharing or
  the fork needs it. It is never shown to the window, never logged, never put in an
  error message, and sent only to
  `github.com` and `api.github.com`, with a time limit on every request. The scopes:
  - `read:user` when you connect, to show who is connected;
  - `repo` only if you choose Allow sharing, for sharing a Files folder as a private
    repository in your own account and giving a file a public link;
  - `public_repo` only if you choose Set up my extension registry fork and approve it,
    to fork `zahranzarook/grit-plugins-registry` into your account. That fork is made only
    when you then choose Fork it now; nothing is forked, created or written before.
  Disconnect removes the token from the keychain and the file; revoke Grit Studio under
  Settings, Applications on github.com to withdraw its access there too.
- **Keys** (Preferences, Keys): API keys for Pexels, Pixabay, Freesound and Google
  Fonts, if you give one, are kept in the system keychain under `Grit Studio keys`, or,
  where there is no keychain Grit Studio can use (or it fails), in `keys-private.json`
  in Grit Studio's folder, readable only by you (0600 on macOS and Linux; your own
  profile folder on Windows). The panel says which of the two holds each key, and a
  key in the file moves to the keychain the first time a feature uses it. The keychain
  is asked only when you save or remove a key, or use a feature that needs it; opening
  Grit Studio or any page reads `keys.json`, which records which keys are kept and
  their last four characters, never a key. A key is sent only to the service it
  belongs to, and never shown to the window or logged. Openverse, ccMixter and
  Fontsource need no key.
- **Stock** (Stock & templates): a search goes from this computer straight to the
  sources you chose (`api.pexels.com`, `pixabay.com`, `api.openverse.org`,
  `freesound.org`, `ccmixter.org`). The thumbnails, previews and files you save are
  then fetched by Grit Studio from the addresses that answer gave: the service's own
  media servers, or for Openverse the site that holds the original (Flickr, Wikimedia
  Commons and others). Those requests carry no key. Answers are kept in memory for
  24 hours; Grit Studio does not keep what you search for anywhere else.
- **Fonts**: nothing is asked of a font source until you press Browse Fontsource or
  Browse Google Fonts on the Fonts page. Browse Fontsource reads Fontsource's public
  catalogue from `api.fontsource.org`; a family's licence and files come from
  `cdn.jsdelivr.net`. A catalogue read is kept in memory for the rest of the run, so
  switching sources or coming back to Fonts asks nothing again. Google Fonts is used
  only with your own key:
  the catalogue comes from `www.googleapis.com`, the files from `fonts.gstatic.com`,
  and each family's licence from Fontsource's copy at `cdn.jsdelivr.net`. A family is
  installed only when its licence is stated and is OFL-1.1, Apache-2.0 or MIT.
- **Templates**: the list of templates and demos comes from the public repository
  `zahranzarook/grit-studio-templates` at `raw.githubusercontent.com`, only when you choose
  Get the list or Check again, and is then kept on this computer. Each file is fetched
  from there only when you choose Download, with no account, and is kept only if its
  size and SHA-256 match the list.
- **Update checks**: while Grit Studio is open, it fetches the signed catalogue from
  `dl.grittech.io` (or `dl.grittech.io`, the same files, when `dl.grittech.io`
  cannot be reached; a redirect is refused, never followed to the other host) and each
  app's newest release manifest from its GitHub releases.
  These requests carry nothing about you or your computer beyond what any web request
  carries.
- **What is on the way**: by default Grit Studio asks grittech.io nothing about it
  and shows the schedule it was built with, and it learns that the launch is complete
  from the signed catalogue it reads anyway. Only if you turn on Preferences, General,
  Ask grittech.io what is on the way does it ask grittech.io (`/api/upcoming`, then
  grittech.io's when grittech.io cannot be reached),
  once each time it starts (and once when you turn the switch on), never again in that
  run. The command line and the MCP server ask only when given `--ask-site`
  (`ask_site`).
- **Links** in the window open in your own browser, and only addresses on Grit Studio's
  list (`core/src/links.rs`) open; Grit Studio itself makes no request for them. These
  include the nine social links in the sidebar (grittech.io, YouTube, two Reddit
  pages, Instagram, Threads, TikTok, X and Discord), the stock sources' pages and key pages,
  Creative Commons licence pages, Google Cloud's credentials page and GitHub's
  application settings. Request a new Form App opens a GitHub discussion page in your
  browser with your words filled in; Grit Studio sends nothing itself, and nothing is
  posted until you press Start discussion there.
- **Every host Grit Studio itself may contact**: `dl.grittech.io`, `grittech.io`,
  and their mirrors `dl.grittech.io` and `grittech.io` (the catalogue, the store,
  what is on the way, the supporter check, and the files the signed catalogue names,
  which are on `dl.grittech.io`); `github.com`,
  `raw.githubusercontent.com` and the download hosts GitHub hands its release files
  to (app releases, extensions from `zahranzarook/grit-plugins-registry`, templates);
  `api.github.com` (only if you connect GitHub); `api.fontsource.org`,
  `cdn.jsdelivr.net`, `www.googleapis.com` and `fonts.gstatic.com` (fonts);
  `api.pexels.com`, `pixabay.com`, `api.openverse.org`, `freesound.org`,
  `ccmixter.org` and the media addresses their answers give (stock).

## Your choices, your responsibility

Grit Studio's core, installing, opening, updating, rolling back and removing the Form
apps, works without any outside connection beyond the catalogue and the downloads.
Connecting Grit Studio to GitHub, to an agent program or a command-line agent, or to an
outside API is your own choice, always optional, and off until you turn it on. If you
make that choice, you are solely responsible for any damage or harm to your
information, your accounts or your computer that follows from it, including what an
agent you allow does with the access you give it. Give each connection only the
access you need, and remove it when you no longer use it.
