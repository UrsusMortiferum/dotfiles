---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
terminal = "ghostty"
editor = "emacs"
browser = "vivaldi"
fileManager = "thunar"
menu = "fuzzel"
vpn = "protonvpn-app"
statusBar = "noctalia"

-- -------------------
-- ---- AUTOSTART ----
-- -------------------
--
-- -- See https://wiki.hypr.land/Configuring/Basics/Autostart/

hl.on("hyprland.start", function()
  hl.exec_cmd(statusBar)
  hl.exec_cmd(vpn)
end)
