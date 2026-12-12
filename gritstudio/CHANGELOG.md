# Changelog

Grit Studio's own release notes. Each Grit app publishes its own; Grit Studio shows them under Details.

## v0.80.1 · 2026-12-11

### Fixed

- Grit Studio's own catalogue page said it serves 39 MCP tools, one fewer than the server has listed since 0.64.0. It now names no number, so it cannot fall behind again: `./gritstudio mcp` lists every tool in `tools/list`, and the README's count is written from it by `./gritstudio agents sync`.

## v0.80.0 · 2026-12-11

### New

- Grok (xAI's Grok Build) is the fifth agent beside Claude Code, Codex, Cursor and Antigravity: Preferences, Grit Studio in your agent and every app's AI tools tab connect it (in `~/.grok/config.toml`), Ask your agent can ask it, and `./gritstudio agents install grok` sets it up.
- The Form spectrum, the gradient of the Grit Studio mark, is Grit Studio's new default accent for new users: a soft tint on buttons, pressed choices and the active Preferences tab, and the full gradient on small marks such as switches and dots. It is also a choice beside the colour picker (in place of Reset). Grit Studio keeps its four looks: Match the system, Dark, Light and AMOLED Black.
- Interface size in Preferences, Interface: 75, 90, 100, 110, 125 or 150%, or any size from 50 to 200%. Ctrl or Cmd with +, - and 0 change it anywhere, and on macOS the View menu has Zoom In, Zoom Out and Actual Size. The window applies the size before it shows.
- Linux: the AppImage adds Grit Studio to your applications menu, with its icons, the first time it starts, says so once with a Remove button, and Preferences, General can turn it off at any time.
- Linux: an app Grit Studio installs as an AppImage gets its applications-menu entry and icons, kept pointing at the installed version after updates and going back, and taken out when the app is removed.
- About shows Grit Studio's version.

### Changed

- Text on the accent colour is black or white, whichever reads better, so an orange or yellow accent now has black text. A saved accent colour, and your chosen look, stay exactly as they were; only the default for new users changed, and you can switch at any time.
- The app pages of GritConvert, GritRig, GritTailor, GritGen, GritBricks, GritAvatar, GritSocial and GritNetwork give the new ports those apps moved to so that no two Grit apps use the same one: GritConvert 5360, 5361 and 8360, GritRig 5370 and 8370, GritTailor 5380 and 8380, GritGen 5400, 5401 and 8400, GritBricks 5410, 5411 and 8410, GritAvatar 8420, GritSocial 8790, and GritNetwork's development client 5186. Grit Studio's own ports do not change.

### Fixed

- Linux AppImage no longer crashes at start on Wayland desktops; it uses the system's Wayland libraries when present; GRITSTUDIO_BUNDLED_WAYLAND=1 keeps the AppImage's own copies; deb, rpm and Flatpak are not affected.
- Windows: Ask your agent no longer puts your question on the command line where the command interpreter could change or act on it. Claude Code and Codex read it on standard input and Grok from a private file, Claude Code's settings come from private files, an agent installed with npm starts as its node script, and any other .cmd starts only with words the command interpreter passes unchanged.
- Ask your agent's "Asking" and "It could not answer" lines are translated in Spanish, and so is the sentence on each app's AI tools tab.

## v0.79.1 · 2026-12-10

### Changed

- The release dates follow the website's again, each opening at 11:59 PM Eastern: GritAvatar, GritDepth and GritSocial on 9 December, FormSplat and FormLingo on 13 December, and FormBench and FormField.io on 17 December.

## v0.79.0 · 2026-12-09

### New

- Three apps join the family: GritAvatar (2.5D characters rigged, animated and given a voice), GritDepth (depth maps, masks and 3D from pictures and video) and GritSocial (social posts for your own accounts). Each has its page, its dark and light icon and its colour, and installs from Grit Studio once its first release is out. Home counts 45 of the family's 49.

### Changed

- The release dates follow the website's: GritAvatar, GritDepth and GritSocial on 9 December, and FormBench, FormSplat and FormField.io on 17 December.

## v0.78.1 · 2026-12-09

### Fixed

- Linux: installing an app shipped as a .deb (such as GritCut) from Grit Studio's AppImage could stop with "dpkg-deb could not unpack the deb package ... liblzma.so.5: version 'XZ_5.4' not found", seen on Arch. The unpacking tools now use the system's own libraries, not the ones packed in Grit Studio's AppImage.
- Linux: a .deb now unpacks through bsdtar when dpkg-deb is missing or fails, so Arch and other systems without dpkg can install it.

## v0.78.0 · 2026-12-08

### Added

- The first time Grit Studio opens, it asks where to keep your Grit apps: choose a folder, or paste a path (D:\Grit apps on Windows, /Volumes/Drive/Grit apps on a Mac, /media/you/Drive/Grit apps on Linux). Use the default folder keeps today's place.
- Preferences, Catalogue: the apps folder also takes a pasted path, and Where things go sets the folder for projects and files, extensions and plugins, stock media and fonts, each on any drive.
- Each app's Versions tab: Where it goes moves that one app to a folder of its own.
- Preferences, Apps: Graphics. Automatic picks Compatibility for older graphics cards (such as a Radeon HD 7670 or a GeForce GT 730) on Windows and Linux, so the apps Grit Studio opens, and Grit Studio itself after a restart, stay off Vulkan and the newest OpenGL paths those cards lack. Standard and Software can be chosen too.
- Linux: Flatpak is a package choice. Grit Studio installs an app's Flatpak into your own Flatpak installation, goes back a version and removes it, and runs inside a Flatpak itself.

### Changed

- An app's download now waits next to the app's folder instead of in Grit Studio's own folder on the system drive.

## v0.77.0 · 2026-12-08

### Added

- Preferences, Catalogue, This computer: "Apps go in" now shows the real folder, and Change folder... picks another one, on any drive. The apps already installed move with it, and later installs and updates go there too. Use the default folder moves them back. Close the apps first; Grit Studio says which one is still open.
- On Windows, if Grit Studio itself is installed outside your user folder and Program Files (on another drive, say), and no app is installed yet, apps go in an Apps folder next to Grit Studio.

### Fixed

- On Windows an app's launcher no longer disappears right after Grit Studio installs it. The app's own installer made Start menu and desktop shortcuts into a temporary folder that Grit Studio then renamed. Grit Studio now asks it to make none and keeps its own Start menu entry for each app, under Grit apps. The entry follows updates, Go back and a folder move, and is removed with the app.

## v0.76.2 · 2026-12-05

### Fixed

- Every app page shows its screenshot. FormBench's was there but no longer found under its name, and GritRecord, GritAccounts, GritCite, GritBricks, GritChem and GritRender had none, so their pages showed the icon instead.

### Changed

- GritRender has its final icon.

## v0.76.1 · 2026-12-05

### Fixed

- GritChem and GritRender say which app each stands in for: GritChem is in place of ChemDraw and GritRender of KeyShot, on Apps, Home and their own pages. They showed no such line before.

## v0.76.0 · 2026-12-05

### Added

- GritBricks (brick building on the open LDraw parts library), GritChem (structure drawing for molecules and reactions) and GritRender (3D product rendering) are in Grit Studio, with their own icons, colours and pages. Each shows on Apps and Home as soon as its release is in the catalogue.
- Apps: GritBricks and GritRender are under 3D Editor Apps, GritChem under Design Editor Apps.
- Home: Grit Studio counts 49 apps. Each app not released yet, including those not announced, shows as a "?" in the family's row of icons, and a "+" at the end of the row opens Request a new Form App, as the tile at the foot of Home does.
- For the owners: `./gritstudio family add` brings a new app in from the website (its entry, page, icons, colour and category) in one step, and `./gritstudio family size` sets how many apps the family counts.

### Changed

- Buffering... follows the schedule of 5 December: today is GritBricks, GritChem and GritRender; 9 December is FormBench and two more apps; 13 December shows one more app beside the sealed day.

## v0.75.0 · 2026-12-01

The first published release since v0.73.2. It holds everything listed under v0.74.1 and v0.74.0 below, which were not published on their own.

## v0.74.1 · 2026-12-01

### Changed

- grittech.io is now the Grit apps' website. Every link Grit Studio opens (Official Site, Leave a Review, Every release, supporter codes, GritPlugins's page) goes to the same page on grittech.io. grittech.io is a full mirror of it, and its links still open.
- The catalogue is read from dl.grittech.io. If dl.grittech.io cannot be reached, Grit Studio reads the same catalogue from dl.grittech.io. Apps install from either address, as the signed catalogue names them.
- Grit Studio's own updates are looked for on dl.grittech.io first, then on dl.grittech.io. Copies of Grit Studio already installed keep using dl.grittech.io, which stays.
- What is on the way and the supporter check ask grittech.io, and ask grittech.io only when grittech.io cannot be reached.

### Fixed

- Make one on the Extensions page opens GritPlugins's page on the website. Before, Grit Studio refused to open it.

## v0.74.0 · 2026-12-01

### Added

- GritAccounts (books for a small company) and GritCite (a reference library that cites into the app you write in) are in Grit Studio, with their own icons and pages, and GritRecord is listed as available. Each shows on Apps and Home as soon as its release is in the catalogue.
- Home's upcoming apps section is now called Buffering... and follows the new dates. 1 December is GritRecord, GritAccounts and GritCite. 5 December is FormBench and two more apps, and 9 December is three more. 13 December shows 1 app, still sealed. With a supporter code the names show: FormBench, GritBricks and GritRender on 5 December; GritSocial, FormSplat and FormField.io on 9 December.
- Leave a Review, a tile beside Request a new Form App, opens the grittech.io reviews page in your browser.
- Help is in the top bar, between Notifications and Preferences, and GitHub joins the links at the foot of the side panel.
- Preferences, About has Third-party notices: the licence text of every component that ships inside Grit Studio, shown when you open the section.

### Changed

- The cards in Buffering... are all the same height, Request a new Form App and Leave a Review included. They are taller while supporter names are shown, so that three names fit in every card.

### Fixed

- Apps puts every newer app in the section that matches what it does, instead of under Tooling & Utilities. GritGen is under Image Editor Apps; GritAccounts and GritCite under Document Editor Apps; GritPromo and GritRecord under Video Editor Apps; GritRig under 3D Editor Apps; GritNetwork under Code Editor Apps; GritMemory under Agentic Apps. GritLibrary, GritConvert, GritDock and FormBench stay under Tooling & Utilities.
- Every app has its own colour in the window again. GritPromo, GritNetwork, GritCAD, GritGen, GritTailor, GritAnimate, GritRig, GritMemory, GritConvert, GritCode, GritPublish and GritRecord showed in a plain cream or grey in their name, version pill, cards and dock tile; they now take their colours, and every app uses the same colour as on grittech.io. The three demos inside Grit Studio show the colours too.
- A newer release on an app's GitHub page is offered only when its checksums are signed by the catalogue's key or by a key the catalogue lists for that app. Otherwise the app's page lists it under "Newer on GitHub" with the reason, and it is not installed.
- When outside agents are set to Ask or Blocked, an agent or the command line can no longer share, publish, add a folder, send a shared folder's changes again, or install, turn on, turn off or remove an extension. It is told to ask you to do it in the window. The window itself is unchanged.
- A public link is made only for a file inside one of your Files folders, and never for a file that a link inside such a folder points to elsewhere.
- Two Grit Studio processes installing at the same time (the window and the command line, for example) take turns, so one no longer removes a version the other has just put in place.

## v0.73.2 · 2026-11-26

### Fixed

- On Linux, nothing that Grit Studio's AppImage sets for its own window reaches the apps it starts any more. 0.73.1 stopped apps from closing; two settings were still passed on. An app opened from Grit Studio now draws its system parts (title bar, file windows) in your desktop's theme and no longer in the AppImage's light or dark Adwaita, and it reads the system's data folders in their usual order.

## v0.73.1 · 2026-11-26

### Fixed

- On Linux, an app installed from a deb or an rpm no longer closes when Grit Studio's AppImage starts it. Grit Studio's AppImage carries its own copy of the system's window toolkit and tells its own window where to find it; every app it started was told the same, and an app using the system's own copy then closed as soon as it had to draw an icon. GritPhoto from its rpm closed at once ("it closed right after starting"); others would have closed when a system file window appeared. Grit Studio now starts apps, terminals, the file manager, the browser and agent programs without those settings. Apps installed as AppImages were not affected, nor was Grit Studio installed from its own deb or rpm.

## v0.73.0 · 2026-11-26

### Added

- On Linux, Preferences, Updates has a Linux package choice: Automatic, AppImage, deb or rpm. It decides which kind of file an install or an update takes when an app offers more than one. An app without the kind you chose takes the next one in the automatic order, and an app that is already installed keeps its file until it is next installed or updated. On the command line it is `preferences --linux-package`.

### Fixed

- On Linux, Grit Studio no longer takes whichever file happens to come first in the catalogue. Automatic means the AppImage, then the deb, then the rpm. GritPhoto was installed from its rpm on every Linux computer, because of how its file names sort; it now installs from its AppImage unless you choose otherwise.
- Repair recognises an installed app's file whatever kind it is.

## v0.72.0 · 2026-11-25

### Added

- GritMemory installs from Grit Studio. GritMemory is a command line program with a plugin for coding agents, not an app with a window, and on a Mac its install stopped at "the disk image holds no .app". Grit Studio now unpacks a disk image that holds a program instead of an app, and Open starts the program's own guided installer in a terminal window: Terminal on a Mac, a console window on Windows. Linux has no GritMemory file in the catalogue yet.

### Fixed

- On the way no longer names an app that is already out. After the dates of two groups changed places, 28 November still showed GritNetwork, GritMemory and GritCode, from names Grit Studio had kept from an earlier answer by grittech.io. A kept name that belongs to an app that is out is now left off; Check again in Preferences brings the current names.

## v0.71.8 · 2026-11-25

### Fixed

- Home counts Grit Studio itself among the Grit apps that are out. With 32 apps out it said "31 of 36 out" above a grid of 37 tiles; it now says "32 of 37 out", and the first line of Apps says 32 as well.

## v0.71.7 · 2026-11-25

### Changed

- The schedule built into Grit Studio follows the new dates: GritNetwork, GritMemory and GritCode on 25 November, and GritPromo, GritRig and GritGen on 28 November. On the way shows the same two dates as before; the three apps counted under each have changed places. An app still appears only once it is in the signed catalogue.

## v0.71.6 · 2026-11-23

### Changed

- Preferences is a third button in the top right corner, after Ask your agent and the notifications bell, with the same gear and the same size. It opens the same Preferences window as before. The Preferences entry is gone from the side panel and from its collapsed rail, which now end with the row of links.

## v0.71.5 · 2026-11-23

### Fixed

- GritPublish's page shows GritPublish's preview stage, with a sample site, its routes and the inspector, instead of the app's Home screen.

## v0.71.4 · 2026-11-23

### Fixed

- Apps has its "Instead of Adobe" section back, first, as in 0.70.2. Every other app is under "A tool for every canvas", in its sub-sections: GritCAD under 3D Editor Apps, GritAnimate under Video Editor Apps, GritPublish under Web Editor Apps.
- On Apps and Updates the text between an app's name and its buttons starts at the same place in every row and moves toward the middle as the window widens, instead of hugging the name. "Available", "Update to" and "Installing" start at the same place in every row, left aligned. The version pill stays directly left of the first button.
- Dates (a release, each version, the catalogue, the opening days) are shown in your own time zone. A release made on the evening of 22 November in New York no longer reads 23 November.
- An app page no longer says "Opens: Not yet" for a released app; the line appears when the catalogue names the files the app opens.

### Changed

- Every `···` opens the app's side window, the same window an install shows its steps in. With nothing running it shows the installed copy: PASSED, when it was installed, and the install's steps with what Grit Studio kept about each ("not kept" where nothing was kept). Below are a card per version (Back to, with its date, size, What changed and Go back or Install) and one card with Update automatically and Remove from this computer. A job started from it shows its steps in the same place. It closes with its cross, Escape or a click outside. The `···` on Extensions and on Fonts open the same window with what they held; no dropdown is left.
- GritPublish's page has its text, what it does, how it works and a screenshot.

## v0.71.3 · 2026-11-22

### Changed

- Your API keys (Pexels, Pixabay, Freesound, Google Fonts) are set in a new Preferences panel, Keys. It shows for each key what it is for, whether one is kept, its last four characters and where it is kept, with Save, Remove and Get a free key. Stock & templates and Fonts no longer hold key fields: a source chip that needs a key reads "add a key" and opens the panel, and Fonts has one button to it.
- Grit Studio asks the system keychain only when you save or remove a key or use a feature that needs it, and then once a session. Opening Grit Studio, any page or Preferences reads a small index of which keys are kept, never a key.
- Where a computer has no keychain Grit Studio can use, a key, or the GitHub sign-in, is kept in a file in Grit Studio's folder that only you can read, and the panel says so; it moves to the keychain the first time it is used once one is there. Before, such a key was refused.
- Profile shows who is connected to GitHub without asking the keychain or GitHub; the sign-in is read when sharing or the fork needs it. The outside-agents seal is read from the keychain once per run instead of on every check.

### Known issues

- A key or GitHub sign-in saved by 0.71.0 to 0.71.2 shows as not kept until you save it again (or connect again) in this version, because Grit Studio no longer searches the keychain at start to find it.

## v0.71.2 · 2026-11-22

### Improved

- The three browser demos (Install and files, Updates and trust, Fonts and stock) show the 0.71 interface, with GritCode and GritPublish under their new names and icons. The Files inspector works on the demo's own files. Nothing in a demo asks the outside world: a stock search, the web font sources, the templates list, the extension registry and Connect to GitHub show their screens and say the demo does not connect, and On the way shows the built-in schedule.
- Stock & templates shows its page in one piece once its sources are read, so nothing below them moves when they arrive.

## v0.71.1 · 2026-11-22

### Changed

- Grit Studio asks grittech.io nothing about what is on the way unless you turn on Preferences, General, Ask grittech.io what is on the way. It is off by default, also when you update from an earlier Grit Studio. Off, On the way shows the schedule Grit Studio was built with, or the last answer it kept. On, Grit Studio asks once each time it starts and never again in that run; turning the switch on asks once then. Showing Home or coming back to the window no longer asks anything.
- Grit Studio knows the launch is complete from the signed catalogue it already reads: every app of the built-in schedule is out, the sealed day has passed and a new app is in the catalogue. The section then becomes Request (or New app on the horizon) an hour later, as before, without asking grittech.io.
- A kept supporter code is checked again at start only when Ask grittech.io what is on the way is on. Off, the kept answer is shown for 7 days after the last check (or until the code's end date, if sooner); after that Profile says so, and Check again asks grittech.io once.
- `apps` on the command line and in the MCP server asks grittech.io only when given `--ask-site` (`ask_site`). `preferences` reads and sets `ask_site`.
- Connect to GitHub appears in Preferences, Profile: this build carries Grit Studio's GitHub app id. Nothing is sent to GitHub until you press Connect to GitHub.
- SubForm is now GritCode (installed as Substrate), the family's code and text editor in place of VS Code, listed under Code Editor Apps; its id is `gritcode`.
- GritPublish stands in for Wix and Squarespace, is licensed GPL-3.0-only and has its own green. GritCAD stands in for AutoCAD, SolidWorks and Rhino, and GritAnimate's line reads "Animation studio: draw frame by frame, keyframe or perform live on a timeline."

## v0.71.0 · 2026-11-21

### New

- Stock & templates searches Pexels, Pixabay, Openverse, Freesound and ccMixter for images, video and audio. Pexels, Pixabay and Freesound need your own free API key, pasted under Your sources; Openverse and ccMixter need none. Results fill a steady grid, and each opens in a viewer with its licence, its credit line and Save. Saved items go to your Library with a text file beside each holding the title, author, source, page and licence. Non-commercial (NC) and no-derivatives (ND) items are shown with that limit in plain words. From Freesound, Save keeps the high-quality preview MP3, because the original file needs a sign-in its API keys cannot give.
- Templates and demos for every public Grit app, one section per app, from the public repository nodemode-dev/gritstudio-templates on GitHub. Nothing is fetched until you choose Get the list; each file is downloaded only when you choose Download (or Download all for an app), kept only if its SHA-256 matches the list, and saved in a Templates folder that Files also shows. Show in folder, and Open in the app when it is installed.
- Fonts can come from Fontsource, with no account, and from Google Fonts, with your own API key. Nothing is asked of either until you press Browse Fontsource or Browse Google Fonts on the Fonts page. Preview a family in its own face with your own sample line, see its licence, and install it; a family is installed only when its source states OFL-1.1, Apache-2.0 or MIT, and the licence is saved beside the files.
- API keys you give Grit Studio are kept in the system keychain, never in a file, never logged, and sent only to the service they belong to.
- An install or a going back shows a card under the app's row that ticks each check as the engine really does it: the catalogue's signature again, the file for this computer, the address, the download, the SHA-256, unpacking, and moving into place (or, going back, finding the kept version, swapping it and holding automatic updates). All the numbers shows the file, sizes, addresses, both SHA-256 values, where it was installed and how long it took. A finished card stays until you close it.
- Files: a project's name opens an inspector with its path, preview, size, kind, versions kept, the last kept SHA-256 and the SHA-256 of the file as it is now, saying whether they match. A text project shows its lines and words and its first lines. Download copies the project into your Downloads folder under a free name (a folder project as a zip), with Show in folder; Keep as a new version keeps one at once.
- On the way can show a sealed day: its date and a seal, nothing else. A supporter's tiles show each app's icon, name and what it stands in for ("Instead of ...", or "A Grit Studio original"). Date to come appears only for apps the schedule lists without a date. The last tile is always Request a new Form App, which opens a prefilled GitHub discussion in your browser; Grit Studio sends nothing itself. After the launch the section is titled Request, or New app on the horizon while a new app is announced.
- The sidebar has the social links under Preferences: grittech.io, YouTube, r/Grit Studio, Reddit, Discord, Instagram, Threads, TikTok and X, with Help last. In the folded rail they turn one at a time like a wheel.
- Profile can set up your own fork of form.ext-registry on GitHub, after you connect GitHub and approve the public_repo permission, with the steps to submit an extension.

### Improved

- Every app row on Updates and Apps is one line high. The installed version sits in a pill in the app's own colour, reading "installed v0.30.0 | 142 MB" with the download size, right beside the buttons; the whole tagline is in the line's tooltip, and the description uses the row's whole width. While an app installs or updates, its row keeps its buttons (disabled) and nothing in it moves.
- On the way's tiles are as tall as their own content.
- What changed opens in place under the row, set as headings, lists and paragraphs, without moving the rows above.
- Notices show five lines at most and scroll beyond that, lay out one app per line with its versions, keep long values such as a SHA-256 on one line, and leave by themselves after 5 seconds unless the pointer or the keyboard is on them. Updates are never red: only a failure is, and each failed update is its own notice.
- The "..." menu is a small panel in Grit Studio's own look, with the keyboard able to move through it.
- The Your apps list in the sidebar scrolls smoothly with a trackpad or a drag and no longer jumps back or shows a blank band. Sidebar tooltips wait until the pointer rests on an icon for a moment.
- Every app page reads its own text and has a How it works section; GritPlugins and GritTailor have their screenshots. The size of an app is named as the download size.
- The page fills the window at any width, with the same margin on both sides.

### Changed

- The Apps page is one section, A tool for every canvas, in ten categories.
- Preferences, Account is now Profile, and its GitHub part is Connect to GitHub, with a plain statement of what is asked, what is kept and where it goes before you connect. Disconnect says how to withdraw Grit Studio's access on github.com too. Version and Check & repair moved to General.
- The tutorial Try a beta beside stable is greyed until a Grit app has a beta.
- The sidebar's title block is tighter, and its icons take the accent colour.
- README and SECURITY list every host Grit Studio itself may contact, and what goes to each.
- Grit Studio asks grittech.io what is on the way once at start, and again only when you show Home and the last answer is 15 minutes old or more. It no longer asks every 15 minutes in the background.
- GritPublish is in the app list with its own icon, and GritRecord is written as the website writes it.
- Each app's "Instead of" line follows what its repository says today: GritConvert (QuickLook, HandBrake and Permute), GritSite (Figma, Framer and Webflow), GritLayout (InDesign and Affinity), GritLibrary (Apple Photos and Adobe Bridge), GritSlides (PowerPoint, Keynote and Google Slides), GritTexture (Substance 3D Painter) and GritSculpt (Nomad Sculpt and ZBrush).

### Fixed

- A file the download server does not have yet is reported as that ("The download server does not have [file] yet"), not as a file that does not match the catalogue. Nothing is written or installed in either case.

### Known issues

- The stock sources, Fontsource, Google Fonts, the templates download and GitHub's connect and fork were built to each service's documentation and have not yet been tried against the live services. The keychain has not yet been tried on a real system either.
- A fork that GitHub had to name differently (for example form.ext-registry-1) is shown, but its address does not open from Grit Studio.
- The website's `/api/upcoming` answered with an error when version 0.71.0 of the site was first deployed on 21 November, and a site fix (0.71.1) is on its way. Until it is live, Grit Studio shows its built-in schedule under On the way, and the supporter view cannot be checked against the live site.
- In a small window, a notice can cover the bottom of the install card.
- The Spanish has not been read by a native speaker.
- The desktop window was not built for this release on the machine that prepared it, and nothing was run on macOS or Windows, or in WebKit.

## v0.70.2 · 2026-11-20

- `gritstudio cli extension-install --path` (and the MCP tool `extension_install` with a path) follows the choice for outside agents, as installing, updating, rolling back and removing an app do: under Ask and Blocked it is refused with the same sentences, under Allowed it goes on to the usual package checks. Installing by id from the signed index is unchanged.
- The catalogue's pages for GritAudio and GritBoard name Antigravity where those apps offer it (GritAudio's Settings, Agents, and GritBoard's terminal dock), and three sentences for GritTailor, GritSculpt and GritConvert have their missing space back.

## v0.70.1 · 2026-11-20

- An extension package that reaches Grit Studio from outside its window, by a `gritstudio://extensions?install=` link, by opening a `.formpkg` with Grit Studio or from another program, is shown in a dialog with its file and path, and installs only when you press Install. Cancel leaves nothing installed. A file you drop on the window installs at once, as before. The new sentences are in Spanish too.
- The catalogue's pages for other Grit apps name Claude Code, Codex, Cursor and Antigravity wherever that app's own README names all four, and the three browser demos are rebuilt with that text.

## v0.70.0 · 2026-11-20

- The two other browser demos, Updates and trust and Fonts, stock and templates, are rebuilt from the current interface: every sentence of Grit Studio's that names the agent programs names all four, Claude Code, Codex, Cursor and Antigravity, and they offer the AMOLED Black appearance and GritRecord's icon.
- The README's status now says released: Grit Studio is built and bundled for macOS, Windows and Linux.

## v0.69.0 · 2026-11-20

- Every sentence that names the agent programs names all four: Claude Code, Codex, Cursor and Antigravity. This covers the line Ask your agent shows when it finds none, GritConnect's line in the app list, and the last line the install scripts print, in English and in Spanish.
- The hub's text follows the rest of Grit Studio: on macOS it is the system's San Francisco, as in GritPhoto; on Windows and Linux it is still Inter. Code and version numbers use the family's monospaced fonts. Colours, spacing and layout did not change.
- The browser demo is rebuilt from the current interface, so it names the four agent programs and offers the AMOLED Black appearance.
- The desktop window was not built for this release on the machine that prepared it, and nothing was run on Windows or macOS.

## v0.68.0 · 2026-11-19

- Antigravity, Google's `agy` program, is the fourth agent program Grit Studio knows, beside Claude Code, Codex and Cursor.
- "Grit Studio in your agent" in Preferences, Apps has a fourth row. Connect adds Grit Studio's own MCP server to Antigravity, in the file Antigravity reads its servers from (`.gemini/config/mcp_config.json` in your home folder); Disconnect takes it out. Only Grit Studio's entry changes: every other server and setting in that file stays as you wrote it, a copy of the file is kept before any change, and a second Connect or Disconnect with nothing to change writes nothing. A server named gritstudio that something else set up is left alone, and Grit Studio says so.
- An app's AI tools tab lists Antigravity too, and Connect adds the app's own MCP server to it along with the other three.
- Ask your agent offers Antigravity when it is on this computer. Antigravity asks you before it uses a tool it has no rule for, and it cannot ask when Grit Studio runs it in the background, so until you have allowed Grit Studio's tools inside Antigravity its answer may not have read your apps. Grit Studio never turns that question off. If Antigravity finishes without an answer, Grit Studio says so instead of showing an empty reply.
- If Antigravity's settings are only in the place earlier versions of it used, Grit Studio writes the current place and tells you the older file was seen and left alone.
- Grit Studio finds `agy` the way it finds the other programs: on your PATH, in the PATH your shell reports and in the usual install folders. On Windows it also looks in Antigravity's own folder under your local app data. Nobody has yet tried this against a real install of Antigravity, on any system: it was built and checked with a stand-in program.
- When an agent program stops with an error, Grit Studio no longer shows a line from the system's `env` tool about passing options as the reason; it shows the program's own last line.
- Cursor's and Antigravity's settings files are now replaced in one step, so a crash in the middle of a write cannot leave half a file.
- On the command line, `--clients` and `ask --client` take `antigravity`, and `./gritstudio agents install antigravity` adds Grit Studio to it from a source folder.
- The desktop window was not built for this release on the machine that prepared it, and nothing was run on Windows or macOS.

## v0.67.0 · 2026-11-19

- Grit Studio can add itself to Claude Code, Codex and Cursor. Preferences, Apps has a new group, "Grit Studio in your agent", with one row for each program: what state it is in, and one button, Connect or Disconnect. Once connected, the agent can see and manage your Grit apps through Grit Studio's own MCP server. Before, Grit Studio could connect an app's server to an agent but not its own, and that took a script from the source folder.
- A program Grit Studio does not find on this computer gets no button; the row says where Grit Studio looked. Cursor is looked for as its command and as the installed app.
- The entry is named gritstudio. If an agent already has a server of that name that something else set up, Grit Studio leaves it alone and says so, on Connect and on Disconnect.
- An entry made by an earlier copy of Grit Studio, or by `./gritstudio agents install`, is shown as connected to another copy; Connect points it at the Grit Studio that is running, and Disconnect removes it. From an AppImage, the entry points at the AppImage file.
- Connecting changes only Grit Studio's entry in the agent's settings file. The rest of Codex's and Cursor's file stays as you wrote it, a copy of the file is kept before any change, and a second Connect or Disconnect with nothing to change writes nothing. Connecting an app's server to Cursor now keeps the rest of that file as you wrote it too; before, its keys were sorted and the file was laid out again.
- On the command line, `connect`, `disconnect` and `app-agents` with no app named are about Grit Studio itself; `--clients` narrows them. With an app named they do what they did.
- Grit Studio's MCP server cannot add or remove Grit Studio in an agent. Only the person can, in the window or on the command line.
- The three browser demos' Preferences say Grit Studio 0.67.0. They were not rebuilt and do not show the new group.

## v0.66.0 · 2026-11-19

- A newer Grit Studio can be acted on. The notice, Preferences and the Updates page now agree, and each has one button: "Install Grit Studio [version] and restart" when this copy can update itself, otherwise "Get Grit Studio [version]", which opens the download page. Before, the notice said a version was available, Preferences said Grit Studio was up to date, and nothing could be clicked.
- The menu bar's Settings item opens Preferences (macOS).
- Claude Code, Codex and Cursor are found when Grit Studio is started from the Dock, the Finder or the Start menu. Before, it looked only where the system's own short program path points, so a program installed by Homebrew, npm or in your home folder was reported as missing. Ask your agent offers Cursor's agent too.
- The side panel keeps its top row, its whole menu and its bottom group with any number of apps installed; only the app list scrolls. With 22 apps the menu had lost Fonts, Stock and templates, Extensions and Learn, and the top row was cut in half.
- The app list in the side panel goes round when scrolled, and fades at an edge that has more.
- Every "..." menu opens whole, inside the window. The menus of the last rows of a list and the menu on an app's page were cut off.
- Preferences shows a gear, not a sun.
- Files rows show Open, Versions and Public link. They were hidden by mistake.
- Going back to the version before says what it did, names the version in the menu ("Go back to 2.1.1"), and the Update automatically switch shows what was set. Before, the switch could stay on and the next settings change could turn automatic updates back on for that app.
- An app's Versions and beta tab lists the versions with date, size and notes, with Install beside each, and shows the version kept to go back to.
- Updates rows show what changed and the download size.
- Remove from this computer asks first.
- An app's page shows where the app is installed and the SHA-256 of what is installed.
- Every app row has a line under its name. GritSheets, GritWriter, GritBoard, GritDock and GritSculpt had none.
- The README's "Latest release" opens this repository's newest release.

## v0.65.0 · 2026-11-19

- On Windows, Open now starts the app's own program. Before, for 14 of the 23 apps (GritPhoto, GritRaw, GritBoard and others) it started the app's helper in a console window and the app never appeared. Apps already installed are fixed without reinstalling.
- Grit Studio never opens a console window when it starts an app or looks at running programs.
- A helper left running by the earlier Open, which kept the app from starting, is stopped when you press Open, as long as the app itself is not open.
- If an app closes right after starting, Grit Studio says so, with the exit code, instead of showing nothing.
- If Grit Studio cannot tell for certain which program opens an app, it says so and names the folder, and starts nothing.
- An app's package can name its program for Windows in form-app.json (`launch.windows`); Grit Studio uses it when it is a program inside the app's own folder.
- Installing, updating, rolling back and removing apps through Grit Studio's MCP server or command line follow the person's choice for outside agents (Ask, the default; Allowed; Blocked), set only in the window under Preferences, Apps, Outside agents. Under Ask the request is refused and the agent is told to ask the person to do it in the window. The saved choice is sealed, and a choice changed outside Grit Studio goes back to Ask. `status` reports it as `outside_agents`.
- An install whose record of files cannot be written now fails with a message instead of being reported as done without the record.
- New theme: AMOLED Black, a true-black theme for OLED screens, in Preferences, Interface, Appearance. The window opens in it with no other theme shown first.
- Grit Studio writes agents/manifest.json (its MCP tools and which only read, its skills), kept in step with the server by `./gritstudio agents sync`; the README's MCP tool count is generated, and documents no longer state how many Grit apps load extensions.
- The documents describe the outside-agents choice (README, wiki Agents, the harness skill), AMOLED Black (wiki), and the supported-versions table in SECURITY.md.
- The three browser demos' Preferences say Grit Studio 0.65.0.

## v0.64.1 · 2026-11-11

- Asking Grit Studio's MCP server for a tool it does not have now says that tools/list names every tool, instead of claiming there are thirty-three (there are forty). A test now holds that message.
- The three browser demos' Preferences say Grit Studio 0.64.1.

## v0.64.0 · 2026-11-09

- Grit Studio's three demos open inside the app: Installs and files, Updates and trust, and Fonts, stock and templates. Home has a Demos section with a card for each, and Preferences has them under Help.
- A demo shows Grit Studio in a prepared state, with sample apps and files, under a bar that says it is a demo. Nothing in it installs, changes or removes your apps, settings or files. Start over resets the demo; End demo returns to where you were.
- Agents can open a demo with the new `demo` tool, and `gritstudio://demo/install`, `gritstudio://demo/updates` and `gritstudio://demo/library` open one from a link.

## v0.63.7 · 2026-11-10

- On a Mac that had apps installed before Grit Studio's data folder moved (v0.58.0), Check and repair no longer calls the installed apps leftovers and deletes them, and updating an app no longer deletes the earlier version kept for Go back.
- Removing an extension and turning it on or off now work for GritSlides's and Grit Studio's own extensions. Both used to fail with "not installed".
- Going back to the oldest of a file's 20 kept versions restores it. It used to delete that version and fail.
- Sharing a second folder with the same name as one already shared now makes its own private repository. Its files used to go into the first folder's repository, where the people invited to the first folder could read them.
- Publishing a changed file again now removes the earlier copy from your public repository, so Unpublish leaves nothing behind.
- Updates now treats beta.10 as newer than beta.9, as automatic updates already did, so the update is shown, counted and included in Update all.
- Pressing Install every released app or Update all a second time while they run no longer starts a second install of the app already downloading.
- On Windows, apps that come as an NSIS or MSI installer now install into Grit Studio's folder when your user folder's name has a space. They used to land in their default folder and could not be opened from Grit Studio.
- On Windows, Ask your agent and connecting Claude Code or Codex work when they were installed with npm.
- On Windows, `gritstudio.bat cli` and `agents` pass on lists with commas, values with `=` and more than eight arguments as typed.
- `./gritstudio mcp` and `./gritstudio cli` rebuild when the release schedule changes, so `apps` reports the current dates.
- Learn no longer lists tutorials for apps that are not out yet.
- When turning an extension on or off fails, its switch goes back to where it was.
- Storage lists each project folder, also when two of them have the same name.
- The updates demo's development server uses its own port, so it runs beside the first demo's preview.

## v0.63.6 · 2026-11-10

- On Windows, `gritstudio.bat mcp`, `cli` and `agents` now pass on the real exit code of what they ran. They used to exit 0 even when the command line, the MCP server or the agents setup failed, so a script or an agent host could not tell.
- GritRecord, the recorder for walkthroughs, podcasts, corporate messages and live feeds, is in the catalogue as in development, with its own icon on the dark and the light tile and its own hue. It appears in Grit Studio once its first release is in the catalogue, as formcompiler now builds it.

## v0.63.5 · 2026-11-09

- Grit Studio installs the build made for your Mac's chip. It used to go by how Grit Studio itself was built, so an Intel copy of Grit Studio running under Rosetta on Apple silicon installed Intel builds of some apps and Apple silicon builds of others. It now asks the Mac. An Apple silicon Mac takes an Intel build only when an app has no Apple silicon build, and Details says it runs under Rosetta; an Intel Mac is never given an Apple silicon build and the app reads "Not built for this computer yet". Windows follows the same rule; Linux never mixes architectures.

## v0.63.4 · 2026-11-09

- Extensions from form.ext-registry load: this build trusts the registry's index key (`core/registry_keys.txt`), so the signed extension index and block list are read instead of refused with "this build trusts no registry key yet".

## v0.63.3 · 2026-11-09

- GritPlugins shows its real icon, the tilted puzzle piece, in the family row, Apps, the sidebar and Details, on a dark tile in dark themes and a light tile in light ones. Grit Studio had kept an early placeholder, a flat upright piece, and the same dark picture for light themes.

## v0.63.2 · 2026-11-08

- GritPlugins, the extension studio, is listed as available like the other apps, now that FormCompiler builds and signs it.
- GritPlugins's licence is shown as GPL-3.0-only, as its repository says; it was listed as Apache-2.0.

## v0.63.1 · 2026-11-07

- Extensions come from form.ext-registry, the one place where Form extensions are reviewed, built and signed. Grit Studio reads the registry's signed index and checks it with registry keys only; the app catalogue's keys never verify extensions. Until this build carries the registry's key, the Extensions page says "this build trusts no registry key yet"; while the registry is private it says "the registry is private or unreachable".
- Every extension from the index must carry its publisher's signature; one without it installs only with the developer setting.
- The registry's signed block list: a blocked extension or version cannot be installed, and one already installed is turned off at once, with a notice naming the reason, and stays off while it is blocked.
- Each extension shows Verified and links its source in the registry. Make an extension still opens GritPlugins.
- Grit Studio no longer ships a starter list of extensions, and its browser preview no longer carries extension packages; developers point it at a test index with `?extindex=`.

## v0.63.0 · 2026-11-07

- Grit Studio is the hub for extensions in every Grit app that loads them: GritPhoto, GritCut, GritAudio, GritPDF, GritSlides, GritRaw, GritSpace, GritEncode, GritFX, GritConnect, GritDock, GritSkills and Grit Studio. The Extensions page has a filter per app, and an extension's details say which app it goes to and the panels and commands it adds.
- An app picks an install, a switch on or off, or a removal up while it runs: the notice says "{name} {version} is ready in {app}", with Open {app} when the app is installed. An app older than its first extension-aware release still uses the change the next time it starts.
- Extensions made for a newer extension API, and native extensions, are refused with the reason.
- `gritstudio://extensions?product=...` opens the Extensions page for that app (each app's Manage in Grit Studio), and `gritstudio://extensions?install=...` installs a package file through the usual checks.
- Make an extension opens GritPlugins, the new extension studio, or its page on grittech.io. GritPlugins is listed with the other apps.
- The command line and the MCP tools name the thirteen apps and report live pickup.

## v0.62.4 · 2026-11-07

- Two more browser demos open offline beside the first: `demos/updates` (updates, go back, a beta beside stable, release notes, and a Trust page that runs every check step by step and refuses a tampered catalogue, download or package) and `demos/library` (fonts, stock with credit lines, templates and Learn). The first demo links to both.

## v0.62.3 · 2026-11-07

- The loading bar on the start-up card moves again; the last release left it stopped at the start.

## v0.62.2 · 2026-11-07

- The start-up card matches the other Grit apps: the same rounded card, icon and loading bar, held for 2.6 seconds before the window appears whole.

## v0.62.1 · 2026-11-07

- The browser demo opens on real media instead of generated placeholders: four photographs, a golden-hour clip, a piano piece and a PDF of field notes under Files, plus screenshots of Grit apps. Open plays the video and the music, shows a PDF's pages and title, and every file's source and licence is listed in `demo/CREDITS.md`. App pages in the demo show each app's icon instead of a window capture, because those captures contain photographs without a verifiable licence.

## v0.62.0 · 2026-11-07

- A browser demo: open `demo/index.html` to run Grit Studio offline. Installs check a signed catalogue and each download's SHA-256, updates keep the version they replace, your own files keep versions, and Open shows what is inside what you drop.

## v0.61.0 · 2026-11-06

- Every app shows its own new icon, in dark and light, following your theme.
- Apps go by their true names everywhere: GritSpace, GritSlides, FormBench, GritConnect, GritSkills and GritChat.
- FormBench's releases are found again: Grit Studio now uses the same id for it as the catalogue.
- On the way follows the new release plan: Groups 1 to 7 open from November 10 to November 28.
- FormCompiler is no longer listed as an app. It builds and publishes the Grit apps on GitHub and is never installed.

## v0.60.0 · 2026-11-06

- Grit Studio opens straight onto your apps. It shows the catalogue it already has the moment the window appears, then checks grittech.io and GitHub for anything newer in the background, instead of waiting on the network every time it starts.
- The start-up check is much quicker when it does run: connections are reused, every request gives up after a few seconds instead of hanging, each app's release files are sized at the same time instead of one by one, and the catalogue is fetched once per start instead of twice.
- The splash screen no longer holds the window back for a fixed 2.6 seconds.
- Fonts is no longer empty: twelve open fonts ship inside Grit Studio (Inter, Manrope, DM Sans, Space Grotesk, Bricolage Grotesque, Syne, Fraunces, Lora, Instrument Serif, JetBrains Mono, IBM Plex Mono and Caveat), each shown in its own typeface, and they install without a download.
- Stock & templates is no longer empty: eight public-domain photographs and GritCut's warm colour look ship inside Grit Studio, each with its credit line.
- Fonts, Stock & templates and Extensions now connect to the grittech.io store. Whatever the store offers is added to the starter library, and each page says whether the store answered.
- Extensions explains that no Grit app has published one yet, instead of showing a blank page, and checks again each time you open it.

## v0.59.0 · 2026-11-06

- Installing works on macOS again. Grit apps come as disk images with a licence, and Grit Studio now accepts it for you instead of the install being cancelled.
- A new look, Grit Studio's own: the same window, controls and themes as GritPhoto, GritSlides, GritRaw and GritFX, with every app in its own colour.
- Home: the whole family at a glance (34 apps, the ones that are out lit, the rest waiting with their dates), your installed apps with Open and Update, one button to install every released app, and the apps still to get.
- Drop a file on Grit Studio to find the app that opens it, or open it straight away if that app is installed.
- Every app has its own page with its screenshot (light or dark, following your theme), what it does, what's new, versions and beta, and its AI tools.
- The sidebar collapses to icons with the handle on its edge, and drags wider or narrower; Grit Studio remembers it.
- Messages appear at the bottom centre in a clear glass outline: red for anything that went wrong, and in the app's own colour for anything about that app.
- The family is the 34 apps and names from grittech.io: GritSlides, GritSkills, GritConnect, GritChat and the rest. Each app shows one state everywhere: Install, Installing, Open or Update.
- The Included and Beta pages are gone; there is no plan to show. Betas are on each app's page.
- Learn no longer shows an error while the apps' own tutorials are not published yet.

## v0.58.0 · 2026-11-06

- Grit Studio's identifier is now `io.grittech.gritstudio`, on grittech.io's domain. On macOS your installs, settings and sign-in move to `~/Library/Application Support/io.grittech.gritstudio` the first time v0.58.0 starts, and a link is left at the old folder so GritDock and GritConnect still find them. Nothing is deleted. The login item is renamed the same way.
- Apps, On the way, matches grittech.io: the apps coming on a date, then those with a date to come, as numbers only.
- Supporters can paste the desktop code from grittech.io's thank-you page into Preferences, Account, Supporter, to see the names of the apps on the way. The code stays on your computer; grittech.io is asked only to check it, and Forget removes it.
- Nothing shows before the window is ready, and a first launch with no connection names no app until Grit Studio has heard which apps are released.

## v0.57.0 · 2026-11-06

- Every Grit app's icon is the new v3 icon, in a dark and a light version, and Grit Studio shows the one that matches the theme you choose: in Apps, Home, Files, the app pages and Grit Studio's own icon in the sidebar.
- Grit Studio's own icon follows your theme too: the starting card, the window and taskbar icon on Windows and Linux, and the Dock icon on macOS while Grit Studio runs. The installed app shows the dark icon.
- Apps that are not released yet stay hidden, icons included, as on grittech.io.

## v0.56.0 · 2026-11-06

- Grit Studio shows only the Grit apps that are released, as grittech.io does: an app appears once it has a published release (or you have it installed), and the rest stay unnamed. Under Apps, On the way shows how many apps open next and when, with a link to support the project on grittech.io.
- Each app's page says what it does and what it runs on, from the same descriptions as its page on grittech.io.
- Grit Studio opens like the other Grit apps: a small card with the loading bar, then the window appears whole once it is ready.
- Grit Studio look: dark by default, the family's surfaces, type and orange accent (shared with the other Grit apps on this computer, and changeable in Preferences), no scrollbars, and on macOS a slim title row with the window buttons inside it.
- Preferences is rebuilt like the other Grit apps': sections in a rail on the left, every section as a card in one scrolling page, and a Done button.
- gritstudio.dev is gone from Grit Studio: it is not a Form site. grittech.io is the family's address.

## v0.55.0 · 2026-11-06

- Grit Studio offers the newest release each Grit app has published on GitHub when it is newer than the catalogue's, so apps released since the catalogue was last signed can be installed and updated: on 2026-11-06 that is GritPDF 0.57.3, GritConnect 0.7.8, gritskills 0.7.7, FormSlide 0.30.7, GritFX 0.52.8, GritSpace 0.48.0 and GritDock 0.10.2. The release must name the same repository as the signed catalogue, not be withdrawn in formcompiler's list, and list its files' SHA-256 sums, which every download is checked against before anything is unpacked. The catalogue's release stays in Other versions. An organisation's policy can turn this off with `github_releases: false`, and `GRITSTUDIO_RELEASES=off` does too.
- Apps marked prelaunch in the catalogue can be installed once they have a release (GritDock, GritConnect, GritPDF, gritskills).
- When the download store cannot be reached, Grit Studio reads formcompiler's signed copy of the catalogue on GitHub before the copy it kept.
- Reopening Grit Studio on Included shows Included at once instead of an empty page until it finished loading.
- The update notices, the catalogue line in Preferences and the command line's update link name grittech.io instead of gritstudio.dev.

## v0.54.3 · 2026-11-04

- README in Grit Studio template (Mackin's #8), merged with main. Nothing in the app changed.

## v0.54.2 · 2026-11-04

- The README is rewritten in Grit Studio layout, with screenshots of the app library, Home and Files. Nothing in the app changed.

## v0.54.1 · 2026-11-03

- The installers and the app metadata name NodeAgentc, Inc. as the publisher, with the licence (GPL-3.0-only): the bundle sets `publisher`, `copyright`, `license` and `licenseFile`, so the macOS About panel, the Windows file properties and installer, and the Linux packages say the same.
- The built-in app list names FormSlide's real identifier (`ai.io.grittech.gritslides`) and its repository (`zahranzarook/grit-studio`); it named a `formslide` repository that does not exist.
- The app icon is Grit Studio's unified icon on the desktop and in the browser tab. The repo now has a CODEOWNERS file. Nothing else in the app changed.

## v0.54.0 · 2026-11-03

- Every page scrolls again. The main column grew to the height of its content instead of the window, so the window clipped it and nothing could scroll.
- The release ships the installers as they are, with no zip around them: `gritstudio-[version]-macos-[arch].dmg`, `gritstudio-[version]-windows-[arch]-setup.exe`, and `.AppImage`, `.deb` and the new `.rpm` for Linux. The licence texts sit beside them as `LICENSE.txt` and `LICENSES.md`.
- On Linux and Windows the installer is also the update file, so the separate `-update.AppImage` and `-update.exe` copies are gone. macOS keeps `-update.app.tar.gz`.

## v0.53.5 · 2026-11-02

- Grit Studio's own updates are read from the public download store, `https://dl.grittech.io/gritstudio/updates/latest.json`, and point at the release files there, instead of formcompiler's private release page.
- Links to the Form repositories (Guide, What changed, Report a problem, the app pages and the catalogue) point at the `nodemode-dev` organisation, and Grit Studio opens those addresses.
- Grit Studio opens every link it shows: "Every release" on an app page (grittech.io's download page), GitHub's sign-in page, your shared libraries and published files, your portfolio, and a maker's GitHub Sponsors page. Before, the desktop app refused them. Only https addresses on that list open.
- This build trusts the family's production catalogue key (`P3Cgp37EmB2jOBtTWRNFtO8xMq8hsb+Ii3U5+UrYNtY=`), so the catalogue formcompiler signs and publishes is used instead of being refused as untrusted.

## v0.53.4 · 2026-10-30

- The Windows release builds only the NSIS setup, the installer it ships; `GRITSTUDIO_BUNDLES=nsis,msi` still builds the msi for a managed rollout. Nothing in the app changed.
- The build scripts use Tauri CLI 2.12.3 on every run instead of the newest 2.x of the day.
- Line endings are fixed for Windows checkouts: CRLF for .bat, .cmd and .ps1 scripts, LF for everything else.

## v0.53.3 · 2026-10-26

- The command line no longer reports a crash when the program reading its output stops early (`gritstudio-cli apps | head -1`): it ends quietly with success, since the action had already finished.
- A test suite now checks the catalogue's signature, the downloaded file's SHA-256, installing, updating, rolling back and removing, the organisation's policy and the closed output pipe, and runs on every change.

## v0.53.2 · 2026-10-26

- Release builds keep their symbols (`strip = false`), because macOS builds fail when the release profile strips the binary. Nothing in the app changed.

## v0.53.1 · 2026-10-25

- The interface's development server moves to vite 8.3.5, which clears two command-injection advisories in its `launch-editor`. A development dependency only: nothing in the app changed.

## v0.53.0 · 2026-10-25

- Installed apps can be reached by agents: when a release's bundle carries no `form-app.json`, Grit Studio writes the release's own (from the catalogue, checked) into the install, so `app-mcp`, `app-agents` and Connect work for every app that declares an MCP server.
- `form-app.json` can name the app's program (`agents.mcp.binary`) instead of a path; Grit Studio finds it whether the install is a macOS app, a deb or rpm, a Windows program or an AppImage.
- Every install now has a record of each file's SHA-256 beside it (`<version>.files.json`, listed in `installed.json`), removed with the version; GritConnect 0.7.1 checks an app against it before starting it.

## v0.52.1 · 2026-10-25

- The MCP tools `shares` and `extensions` describe the portfolio address and support links, and Grit Studio's agent skills know `org-package`, FormRanker, the Included tab and the engine's policy, deploy and sharing files.

## v0.52.0 · 2026-10-25

- `org-package` makes one folder for a managed rollout: Grit Studio's msi, dmg, deb, rpm or AppImage, the organisation's policy, their SHA-256 sums and an install script that puts the policy in place before Grit Studio's first start.
- The Organisations page now says which installers need an administrator: the msi installs for every user, the NSIS setup for one person.

## v0.51.0 · 2026-10-25

- Included, in the sidebar after Learn: what the free plan covers, every app and tool with its licence, and the fonts, stock, extensions and tutorials that come with it. Nothing is sold, so there are no offers.
- An extension can carry a link to support its maker, shown in its details; the extension stays free either way.
- Your public links now make a portfolio: the front page of `gritstudio-public` lists every public file, with pictures shown, and the Public link dialog shows its address.

## v0.50.1 · 2026-10-25

- FormRanker, the family's parity, testing and feedback app, is listed in Family tools.

## v0.50.0 · 2026-10-25

- Each app's page says whether its releases carry agent skills, with a link to read them in gritskills.
- Each app's Use with your AI tools section points to GritConnect, one connection to every Grit app at once.

## v0.49.0 · 2026-10-25

- Every app is shown with its own icon, in every list, card, app page and in Files; no more two letters on a coloured square.
- The app list is the family formcompiler builds: GritPDF, GritWriter, GritSheets, GritBoard, GritSculpt, Format and GritDock join; FormSim, FormUI, FormApp and FormHub leave. GritConnect, gritskills and GritDock sit under a new heading, Family tools.

## v0.48.0 · 2026-10-25

- Files, Share: share a folder as a private repository in your own GitHub account and invite people by their GitHub username; run it again to send what changed.
- Files, Shared with you: accept a library someone shared with you; it arrives in Shared inside your projects folder, and Get the latest brings what changed.
- Files, Public link: give a file a link anyone can open (kept in gritstudio-public in your account) and remove it again.
- Preferences, Account: Allow sharing, when you signed in with profile access only.
- Command line: `shares`, `share`, `share-send`, `share-accept`, `share-pull`, `publish`, `unpublish`; MCP tools for each.

## v0.47.0 · 2026-10-24

- Preferences, Account: sign in to your own GitHub account, optionally, with a code you enter on github.com. Nothing in Grit Studio needs it; sharing from Files will use it. Grit Studio asks only to read your profile, and keeps the sign-in in this computer's keychain.
- `gritstudio-cli account`, `sign-in` and `sign-out`; the MCP server's read-only `account` tool.
- On Linux, building Grit Studio needs the D-Bus headers (`libdbus-1-dev`).
- A failed Windows login item now says so, instead of mentioning the record of installed apps.

## v0.46.1 · 2026-10-24

- Notices, the self-update status and the Versions dialog follow the chosen language; only error text from the engine itself stays English.
- A slow first start no longer swaps the font after the window is shown, so nothing on Home moves (it showed in Spanish).

## v0.46.0 · 2026-10-24

- Preferences, General: Open Grit Studio when I log in, off by default. It opens the window and nothing else; turn it off and the login item is removed.
- Other versions shows each release's date. With formcompiler 0.4.2 the list keeps the newest release of every earlier major version, not only the last five.
- The `preferences` command and MCP tool take `open_at_login`; the window applies it when it next starts.

## v0.45.1 · 2026-10-24

- Claude Code counts as connected only when the app is in your user settings; opening Grit Studio inside a project whose `.mcp.json` names the app no longer reads as connected.
- GritConnect and gritskills are listed under their own names (`gritconnect`, `gritskills`, identifiers `ai.nodemode.*`); gritskills replaces the planned FormSkill.
- The agent skill explains GritConnect (one connection to every Grit app, installs through Grit Studio) and gritskills (the apps' released skills).

## v0.45.0 · 2026-10-24

- Reads an app's `form-app.json` in format 2, which formcompiler now writes into every release: whether the app has an MCP server, and its skills. Format 1 files still work. `app-agents` shows the file as read, and an app is only offered to Claude Code, Codex and Cursor when its install names a server Grit Studio can start.
- The catalogue's new agents fields (whether an app has an MCP server and skills; each release's manifest and skills archive with its digest) are read and kept, and the catalogue schema accepts them.

## v0.44.6 · 2026-10-24

- LICENSE, NOTICE and the README name the copyright holder, NodeAgentc, Inc., and Preferences, About shows "by GRIT" under the version.

## v0.44.5 · 2026-10-23

- The installed app and every release zip carry Grit Studio's licence and third-party licence ledger (LICENSE, LICENSES.md, NOTICE). The crate audit is recorded in LICENSES.md, with the crates under other licences in their own table.

## v0.44.4 · 2026-10-23

- A trademark notice in the README and NOTICE, and the README, wiki and agent notes no longer describe Grit Studio as a Creative Cloud alternative or layout. No change to the app itself.

## v0.44.3 · 2026-10-22

- Grit Studio reads Grit Studio's signed catalogue from formcompiler (`nodemode-ai/formcompiler`), where every Grit app is now released. A custom catalogue address in Settings still wins.
- Grit Studio's own updates come from formcompiler's `gritstudio-updates` feed, and each app's "Every release" link opens formcompiler's release page.
- The repository's GitHub Actions now run checks only (interface, engine and scripts); releases are built by formcompiler as `gritstudio-vX.Y.Z`.

## v0.44.2 · 2026-10-20

- A new app icon: an app rising out of a glowing portal, in Grit Studio colours. The same mark in the dock, the taskbar, the installers and the browser tab.

## v0.44.1 · 2026-10-13

- `./gritstudio desktop build` builds the desktop app from the repo root: the macOS build on a Mac, the Linux .deb and AppImage elsewhere.

## v0.44.0 · 2026-10-12

- Files keeps a version each time you save while Grit Studio is open, not only when you look. An open Versions window tells you when a new one was kept.
- A project's preview shows in Files when its app writes one beside it (`[file].preview.webp`).
- `gritstudio cli watch` keeps versions the same way from a terminal.

## v0.43.0 · 2026-10-12

- Steadier start: the window no longer shows a half-built page for a moment on a busy computer, and notices no longer push each other around (one shows at a time; the bell keeps them all).
- Font updates: when the font library has a newer version of a font you installed, the bell says so and Fonts offers Update.
- A troubleshooting page for extensions that will not install, linked from Extensions.

## v0.42.0 · 2026-10-12

- Check and repair, in Preferences, About: finds apps whose files went missing or have nothing to open, earlier versions that are gone, unfinished installs, leftovers and old downloads, and repairs them with one button. `gritstudio cli repair` reports, and `--fix` repairs, with no window.
- Update when I close it, in an app's More menu: the update waits until the app is closed, then installs while Grit Studio is open or the next time it starts.
- A web page can link to a Form project file (`gritstudio://file/gritcut?url=...`): Grit Studio asks first, saves it in From the web in your projects folder and opens it in its app. Only Form project files are accepted.
- Command line and MCP: `repair`; `update` takes `later`; `gritstudio cli later`, `open-url`.

## v0.41.0 · 2026-10-12

- Language: Preferences, General now offers English and a first draft in Spanish. Grit Studio opens directly in the language you choose. The Spanish has not been reviewed by a Spanish speaker yet, and some messages are still in English.
- When Grit Studio opens: Home, or where you left off. It opens straight on that screen.

## v0.40.0 · 2026-10-12

- Learn: tutorials you follow step by step, six for Grit Studio itself and the Grit apps' own from a signed index, with your progress kept on this computer. Each step can take you to the screen it is about.
- Home ends with Suggested for you: your next tutorial step, a projects folder if you have none, and an app you could add. Worked out on this computer; nothing is sent.
- Notifications are filed by kind (updates, installs, files and library, agents, learning, Grit Studio). Show one kind in the bell, and choose in Preferences which kinds pop up.
- Ask your agent: ask Claude Code or Codex, already on your computer, about your apps from the top bar. It can read Grit Studio but cannot install or remove anything from there.
- Ask the community beside every app's help links.
- `Grit Studio mcp` serves the tools from the desktop app too, and `--read-only` serves only the reading ones.
- Command line and MCP: `learn`, `learn_progress`; `gritstudio ask`.
- The small dialogs fit their content again.

## v0.39.0 · 2026-10-12

- Stock & templates: open-licensed images, video, audio and Grit app templates (CC0, CC BY, CC BY-SA, Apache-2.0, MIT, OFL) with search and kinds. Save one to your Library and its credit line is kept beside it and in `credits.json`; anything under another licence is not saved.
- Use template copies a GritCut, GritPhoto or GritAudio template into your projects folder and opens it in its app.
- Your Library lists what you saved, with its licence and credit, and Remove.
- Command line and MCP: `media`, `media_save`, `media_remove`.

## v0.38.0 · 2026-10-12

- Fonts: an open font library (OFL, Apache-2.0, MIT) with search and kinds. Install a whole family or one style, for you only and with no administrator, and remove it again. Every app on the computer can use them, usually after it restarts.
- Add your own TTF or OTF files once you confirm you have the right to use them.
- Command line and MCP: `fonts`, `font_install`, `font_remove`.

## v0.37.0 · 2026-10-12

- Files: choose folders on your own disk (the system's folder picker, or the suggested Documents/Form). Grit Studio lists the Form projects in them, newest first, with search; opens each in the app that makes it; and keeps up to 20 earlier versions of each, with Go back to this. Nothing leaves your computer.
- Storage: what Grit Studio uses on disk, and each projects folder.
- Command line and MCP: `files`, `folders`, `open_file`, `file_versions`, `storage`.

## v0.36.0 · 2026-10-12

- A Grit app that ships its own MCP server can be connected to Claude Code, Codex and Cursor from its page, or with `connect_agents`. Grit Studio starts whichever version is installed, so the connection survives updates and going back a version. It never replaces a server of the same name that it did not add, and backs up each config file first.
- Command line and MCP: `app_agents`, `connect_agents`; `installs` says which apps have a server; `gritstudio app-mcp` is what the clients start.
- With no network, installed apps still open, and Home says the catalogue could not be reached, with Try again.

## v0.35.0 · 2026-10-12

- A new window, laid out like the Creative Cloud desktop app: a sidebar with Home, Apps (Updates and Beta beneath it), Extensions and Learn; a top bar with search, a notifications bell and Preferences.
- Home is about your apps: the ones you have, each with Open or Update; how many updates wait, with Update all; the whole family as cards with one action each; and what is new in your apps.
- Apps is a list you can filter (all, installed, not installed) and search: one action per app and a More menu with automatic updates, other versions, going back a version and removing.
- Every app has its own page with its facts, its beta, and its guide, releases and problem report links.
- Preferences is a dialog: General (appearance, notices), Apps (automatic updates and a switch for each app), Catalogue, About (version, Grit Studio's own updates, help, managed).
- Notices go to the bell, with a red dot until you read them, and show briefly in the lower right; installs say when they finish.

## v0.34.0 · 2026-10-12

- Organisations: a policy file in a system folder can lock the catalogue address and add its keys, refuse unsigned catalogues, fix the update settings, limit which apps and builds install, and turn extensions or sideloading off. Settings shows who manages the computer and what is fixed; locked settings cannot be changed, and apps that are not allowed say so. A policy that cannot be read stops installs until it is fixed.
- `gritstudio cli mirror` copies the catalogue and every file it names to a folder for an internal server, checks each file, rewrites the addresses and signs the copy with the organisation's key. Computers pointed at it install with no access to the internet.
- Command line and MCP: `policy`.
- See the Organisations page in the wiki for the file, the mirror and silent installs.

## v0.33.0 · 2026-10-12

- Help on every app page (its guide and docs, every release, report a problem), Send feedback on each installed beta, and a Help row in Settings with Grit Studio's guide, what changed, issues and FormHub. Links open in your browser.
- What's new in your apps, on Home: each installed app's version, whether an update waits, and its release notes.
- After an install, Grit Studio says when an earlier copy is still open; it keeps running and the new version opens next time.
- Notices use the apps' proper names, and good news is no longer drawn in the error colour.
- A `gritstudio://` link no longer reshuffles the sidebar; the group holding the current page is marked instead.

## v0.32.0 · 2026-10-11

- Every desktop release kind installs, per user and without administrator: dmg, deb, rpm, msi and NSIS, besides zip and AppImage. Install scripts never run.
- Builds for six systems: macOS on Apple silicon and Intel, Linux and Windows on x86-64 and ARM64.
- Grit Studio can update itself, signed, from Settings, Version, once the updater key is set for releases.

## v0.31.0 · 2026-10-11

- Extensions: install, update, turn off and remove packages from the open catalogue on the Extensions screen.
- Every package is checked against the catalogue's hash, its publisher's signature when it has one, and its own manifest; a package that runs native code must be signed unless you turn on the developer setting.
- Open a `.formpkg` file with Grit Studio to install it; a package the catalogue does not list is labelled as sideloaded.
- Apps pick up their extensions from Grit Studio the next time they start.
- Command line and MCP: `extensions`, `extension_install`, `extension_remove`, `extension_enable`.

## v0.30.0 · 2026-10-11

- Other versions: every app's More menu lists the versions the catalogue offers (the latest and up to five before it) and installs any of them, newer or older.
- Installing an older version on purpose turns that app's automatic updates off, so it stays, and says so.
- Settings: Keep the version before, to go back to (on by default).
- Command line and MCP: `versions`, and `install` with a version.

## v0.29.0 · 2026-10-11

- Automatic updates while Grit Studio is open, on by default, for all apps or app by app, with beta builds as a separate choice and open apps left alone unless you say otherwise.
- Settings, Updates: automatically, beta builds too, only apps that are not open, tell me what was updated. Each app's More menu: Update automatically.
- What's new in each app's Details, from its release notes.
- One notice after each check: what was updated, what failed, what is still waiting, and when a newer Grit Studio is available.
- Only a newer version is ever offered as an update.
- Command line and MCP: `updates`, `update` and `preferences`.

## v0.28.0 · 2026-10-11

- An app that is open is never replaced or removed underneath itself: updating installs the new version beside it for next time; removing waits until it is closed.
- Trusted catalogue keys live in `core/catalog_keys.txt`.
- `gritstudio://app/<id>` links open the app's own page.
- Appearance: System (the default), Dark or Light.

## v0.27.0 · 2026-10-11

- Grit Studio moves to its own repository, with its history, from gritstudio_dev 0.26.0.
- Named Grit Studio throughout: `gritstudio-core`, the `gritstudio` shell, `dev.gritstudio.portal`, `./gritstudio`.
- A command line and an MCP server for Claude Code, Codex and Cursor, with the `gritstudio-harness` skill.
