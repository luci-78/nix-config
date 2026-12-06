hl.window_rule {
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
}

hl.window_rule {
    name  = "fix-xwayland-drags",
    match = {
        class = "^$", title = "^$",
        xwayland = true, float = true, fullscreen = false, pin = false,
    },
    no_focus = true,
}

hl.window_rule {
    name = "float-bitwarden",
    match = { class = "^chrome-nngceckbapebfimnlniiiahkandclblb-Default$" },
    float = true,
    center = true,
}

hl.window_rule {
    name = "nmtui",
    match = { class = "^nmtui$" },
    float = true,
    center = true,
}
