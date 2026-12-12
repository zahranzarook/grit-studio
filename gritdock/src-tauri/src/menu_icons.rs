macro_rules! pack {
    ($id:expr, $light:expr, $($name:literal),+ $(,)?) => {
        match ($id, $light) {
            $(
                ($name, false) => Some(include_bytes!(concat!("../icons/menu/", $name, ".png")) as &'static [u8]),
                ($name, true) => Some(include_bytes!(concat!("../icons/menu/", $name, "-light.png")) as &'static [u8]),
            )+
            _ => None,
        }
    };
}

pub fn bytes(id: &str, light: bool) -> Option<&'static [u8]> {
    pack!(
        id, light, "format", "formbench", "gritcad", "gritsheets", "gritgen", "gritcut", "gritlibrary", "gritslides", "gritlayout", "gritencode", "grittailor", "gritraw", "gritconnect", "formmd",
        "gritanimate", "gritnetwork", "gritvector", "gritpdf", "gritstudio", "gritpromo", "gritpublish", "gritrecord", "gritboard", "gritrig", "gritsculpt", "gritskills", "gritmemory", "gritcode", "grittexture", "gritconvert", "gritdock", "gritwriter", "gritfx",
        "gritphoto", "gritaudio", "gritsite"
    )
}
