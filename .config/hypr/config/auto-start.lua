hl.on("hyprland.start", function()
  hl.exec_cmd("dbus-update-activation-environment --systemd --all && systemctl --user start hyprpolkitagent")

  hl.exec_cmd("awww-daemon")

  hl.exec_cmd([[
    elephant &
    for i in $(seq 50); do
      [ -S "$XDG_RUNTIME_DIR/elephant/elephant.sock" ] && break
      sleep 0.1
    done
    walker --gapplication-service
  ]])

  hl.exec_cmd("env QT_QUICK_BACKEND=software qs -d")

  -- hl.exec_cmd("swaync")
end)
