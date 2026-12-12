//! What the operating system hands the app to open: `gritrecord://` links (the deep-link plugin, a second launch's
//! arguments through single-instance) and files (a `.frec` package, or a video for "Open With"; launch arguments on
//! Windows and Linux, `RunEvent::Opened` on macOS). Both become one `gritrecord://` link the page resolves through the
//! server (`GET /api/documents/deeplink?url=`, the documents feature's parser), so a link and a file go one way.
//!
//! Links are queued until the page says it is ready (`desktop_ready`) and then handed over as JSON string literals.

use std::path::Path;

pub const SCHEME: &str = "gritrecord";
/// Longer links are refused: no route of GritRecord needs more, and it bounds what reaches the page.
pub const MAX_LINK: usize = 4096;
/// The files GritRecord opens: its own package, and videos it can import.
pub const FILE_TYPES: &[&str] = &["frec", "webm", "mp4", "mov", "m4v", "mkv"];

/// A link the app accepts: the gritrecord scheme, no control characters, bounded.
pub fn accept_link(text: &str) -> Option<String> {
    let text = text.trim();
    if text.len() > MAX_LINK || text.chars().any(char::is_control) {
        return None;
    }
    let rest = text.strip_prefix(SCHEME)?.strip_prefix("://")?;
    if rest.is_empty() {
        return Some(format!("{SCHEME}://home"));
    }
    Some(text.to_string())
}

fn encode(text: &str) -> String {
    let mut out = String::with_capacity(text.len());
    for b in text.bytes() {
        match b {
            b'A'..=b'Z' | b'a'..=b'z' | b'0'..=b'9' | b'-' | b'_' | b'.' | b'~' | b'/' => out.push(b as char),
            _ => out.push_str(&format!("%{b:02X}")),
        }
    }
    out
}

/// A file to open as a link, `gritrecord://open?file=<percent-encoded absolute path>` (the documents feature's
/// `src/features/documents/deeplink.ts` form), when its type is one GritRecord opens.
pub fn file_link(path: &Path) -> Option<String> {
    if !path.is_absolute() {
        return None;
    }
    let ext = path.extension()?.to_str()?.to_ascii_lowercase();
    if !FILE_TYPES.contains(&ext.as_str()) {
        return None;
    }
    let link = format!("{SCHEME}://open?file={}", encode(&path.to_string_lossy()));
    (link.len() <= MAX_LINK).then_some(link)
}

/// The links in a launch's arguments (the first argument, the program, is skipped): gritrecord:// links and files.
pub fn from_args<S: AsRef<str>>(args: &[S], cwd: &Path) -> Vec<String> {
    args.iter()
        .skip(1)
        .filter_map(|a| {
            let a = a.as_ref();
            if a.starts_with(&format!("{SCHEME}:")) {
                return accept_link(a);
            }
            if a.starts_with('-') {
                return None;
            }
            let p = Path::new(a);
            let full = if p.is_absolute() { p.to_path_buf() } else { cwd.join(p) };
            file_link(&full)
        })
        .collect()
}

/// The script that gives one link to the page: `window.gritrecordDesktop.link("<json string>")`.
pub fn link_script(link: &str) -> String {
    format!(
        "window.gritrecordDesktop && window.gritrecordDesktop.link({})",
        serde_json::Value::String(link.to_string())
    )
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn only_gritrecord_links_are_accepted() {
        assert_eq!(
            accept_link("gritrecord://record?mode=screen").as_deref(),
            Some("gritrecord://record?mode=screen")
        );
        assert_eq!(accept_link("gritrecord://").as_deref(), Some("gritrecord://home"));
        assert!(accept_link("https://example.com").is_none());
        assert!(accept_link("gritrecord:record").is_none());
        assert!(accept_link("gritrecord://a\nb").is_none());
        assert!(accept_link(&format!("gritrecord://{}", "a".repeat(MAX_LINK))).is_none());
    }

    #[test]
    fn files_become_open_links() {
        assert_eq!(
            file_link(Path::new("/home/a/My Take.frec")).as_deref(),
            Some("gritrecord://open?file=/home/a/My%20Take.frec")
        );
        assert!(file_link(Path::new("/home/a/clip.MP4")).is_some());
        assert!(file_link(Path::new("/home/a/notes.txt")).is_none());
        assert!(file_link(Path::new("relative.frec")).is_none());
    }

    #[test]
    fn launch_arguments_give_links_and_files() {
        let args = ["gritrecord-desktop", "gritrecord://f/abc", "--flag", "take.frec", "x.txt"];
        let links = from_args(&args, Path::new("/work"));
        assert_eq!(
            links,
            vec![
                "gritrecord://f/abc".to_string(),
                "gritrecord://open?file=/work/take.frec".to_string()
            ]
        );
    }

    #[test]
    fn the_script_carries_the_link_as_a_json_literal() {
        let s = link_script("gritrecord://f/a\"); alert(1); (\"");
        assert!(s.contains(r#"link("gritrecord://f/a\"); alert(1); (\"")"#));
    }
}
