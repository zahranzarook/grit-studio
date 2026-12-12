use std::process::ExitCode;

use gritmemory_core::{VERSION, config, mcp};

pub fn run(args: &[String]) -> ExitCode {
    if let Some(other) = args.first() {
        eprintln!("gritmemory: mcp takes no arguments (got {other}); it speaks MCP over stdio");
        return ExitCode::from(2);
    }
    eprintln!("gritmemory mcp {VERSION}: stdio, data folder {}", config::data_dir().display());
    match mcp::stdio::serve() {
        Ok(()) => ExitCode::SUCCESS,
        Err(e) => {
            eprintln!("gritmemory: {e}");
            ExitCode::FAILURE
        }
    }
}
