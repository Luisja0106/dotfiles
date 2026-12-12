-- hl.env("LIBVA_DRIVER_NAME", "nvidia")
-- hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("PATH", os.getenv("HOME") .. "/.local/bin:" .. (os.getenv("PATH") or ""))

hl.env("XCURSOR_SIZE", "30")
hl.env("XCURSOR_THEME", "Nordzy-hyprcursors-catppuccin-mocha-dark")
hl.env("HYPRCURSOR_SIZE", "30")
hl.env("HYPRCURSOR_THEME", "Nordzy-hyprcursors-catppuccin-mocha-dark")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
