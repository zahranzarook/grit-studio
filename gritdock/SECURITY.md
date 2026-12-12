# Security policy

## Supported versions

Security fixes go into the newest release. Please update before reporting, and
check whether the problem is still there.

| Version | Supported |
| --- | --- |
| 0.17.x (latest release) | Yes |
| Anything older | No |

## Reporting a vulnerability

**Do not open a public issue for a security problem.** Use GitHub's private
reporting instead: on the repository's **Security** tab, choose **Report a
vulnerability**. Include what you found, the steps to reproduce it, the version and
platform, and what an attacker could do with it.

You can expect an acknowledgement within a week. We will keep you informed while it
is fixed and credit you in the release notes, unless you would rather not be named.

## What counts

GritDock runs on your own machine and never touches the network, so the things that
matter most are the ways something outside it could get in:

- **Opening apps**: getting GritDock to launch a program that is not a Grit app it
  found, for example through a crafted Grit Studio install record or app bundle. On
  Linux and Windows an app Grit Studio installed is opened only when its program file
  matches Grit Studio's record of its files; getting around that check counts too.
- **Requests to the running GritDock**: a second `gritdock` start, or another program,
  making it do more than show a view or its settings.
- **Icons**: reading a file outside GritDock's own icon cache through the `appicon`
  address the window uses.
- **Files**: writing anywhere other than GritDock's own preferences, or writing to
  Grit Studio's files, which it only reads.
- **The network**: anything that makes GritDock reach the network.

Bugs that need someone to already control your machine, or to run a modified build
of GritDock, are ordinary bugs: please open an issue for those.
