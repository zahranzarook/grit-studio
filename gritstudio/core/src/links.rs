use crate::share::{PREFIX, PUBLIC_REPO};

pub const PREFIXES: &[&str] = &[
    "https://github.com/zahranzarook/",
    "https://github.com/sponsors/",
    "https://grittech.io/download/",
    "https://grittech.io/support/",
    "https://grittech.io/download/",
    "https://grittech.io/support/",
    "https://github.com/zahranzarook/grit-studio/issues",
    "https://www.pexels.com/",
    "https://pixabay.com/",
    "https://openverse.org/",
    "https://freesound.org/",
    "https://ccmixter.org/",
    "https://creativecommons.org/licenses/",
    "https://creativecommons.org/publicdomain/",
];
pub const EXACT: &[&str] = &[
    "https://github.com/login/device",
    "https://github.com/settings/applications",
    "https://grittech.io/",
    "https://grittech.io/reviews/?utm_source=gritstudio",
    "https://grittech.io/products/grit-studio/gritplugins/",
    "https://grittech.io/",
    "https://grittech.io/reviews/?utm_source=gritstudio",
    "https://www.youtube.com/@grittechio",
    "https://www.facebook.com/grittechio",
    "https://www.instagram.com/grittechio/",
    "https://www.tiktok.com/@grittechio",
    "https://console.cloud.google.com/apis/credentials",
];
const GITHUB: &str = "https://github.com/";

pub fn may_open(url: &str) -> bool {
    if url.chars().any(|c| c.is_whitespace() || c.is_control() || c == '"' || c == '\\') {
        return false;
    }
    EXACT.contains(&url) || PREFIXES.iter().any(|p| url.starts_with(p)) || shared_repository(url)
}

fn shared_repository(url: &str) -> bool {
    let Some(rest) = url.strip_prefix(GITHUB) else { return false };
    let mut parts = rest.splitn(3, '/');
    let (Some(owner), Some(repo)) = (parts.next(), parts.next()) else { return false };
    let repo = repo.split(['#', '?']).next().unwrap_or_default();
    let owner_ok = !owner.is_empty() && owner.len() <= 39 && owner.chars().all(|c| c.is_ascii_alphanumeric() || c == '-');
    let library = repo.strip_prefix(PREFIX).is_some_and(|s| !s.is_empty() && s.chars().all(|c| c.is_ascii_alphanumeric() || matches!(c, '-' | '_' | '.')));
    let fork = crate::github::REGISTRY.rsplit('/').next().is_some_and(|name| repo == name);
    owner_ok && (repo == PUBLIC_REPO || library || fork)
}
