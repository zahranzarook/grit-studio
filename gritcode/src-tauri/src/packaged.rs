const ENGINE: &str = if cfg!(windows) { "gritcode-engine.exe" } else { "gritcode-engine" };

pub fn engine_folder() -> Option<std::path::PathBuf> {
    let exe = std::env::current_exe().ok()?;
    let dir = exe.parent()?;
    [dir.join("../Resources/engine"), dir.join("engine"), dir.join("../lib/GritCode/engine"), dir.join("../lib/gritcode/engine"), dir.join("../lib/substrate/engine")]
        .into_iter()
        .map(|folder| folder.join(ENGINE))
        .find(|program| program.is_file())
}
