// The OFX calls that take C varargs are compiled from C (src/ofx_varargs.c); see the note at its top.
// GRITCUT_LINT_ONLY skips the C for a lint of another platform's target, which never links.
fn main() {
    println!("cargo:rerun-if-changed=src/ofx_varargs.c");
    println!("cargo:rerun-if-env-changed=GRITCUT_LINT_ONLY");
    if std::env::var_os("GRITCUT_LINT_ONLY").is_some() {
        return;
    }
    cc::Build::new().file("src/ofx_varargs.c").warnings(true).compile("fcofx_varargs");
}
