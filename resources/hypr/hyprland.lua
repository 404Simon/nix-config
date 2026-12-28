local mod = "SUPER"
local mod_shift = "SUPER + SHIFT"
local scripts = os.getenv("HOME") .. "/nix-config/resources/shell/scripts/"

local terminal = "foot -e sh -c 'tmux a || tmux'"
local browser = "qutebrowser"

local workspace_apps = {
  [1] = browser,
  [2] = terminal,
  [4] = "vivaldi",
  [7] = "thunderbird",
  [9] = "discord",
}

hl.monitor({ output = "eDP-1", mode = "preferred", position = "0x0", scale = 1 })
hl.monitor({ output = "", mode = "1920x1080", position = "auto", scale = 1, mirror = "eDP-1" })

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.config({
  input = {
    kb_layout = "de",
    kb_variant = "nodeadkeys",
    kb_options = "ctrl:nocaps",
    numlock_by_default = true,
    repeat_delay = 180,
    repeat_rate = 50,
    follow_mouse = 1,
    sensitivity = 0,
    touchpad = {
      natural_scroll = true,
      scroll_factor = 0.5,
      drag_lock = 0,
    },
  },
  general = {
    gaps_in = 0,
    gaps_out = 0,
    border_size = 0,
    resize_on_border = false,
    allow_tearing = false,
    layout = "dwindle",
  },
  decoration = {
    rounding = 0,
    active_opacity = 1.0,
    inactive_opacity = 1.0,
    shadow = { enabled = false },
    blur = {
      enabled = true,
      size = 3,
      passes = 1,
      vibrancy = 0.1696,
    },
  },
  cursor = { no_hardware_cursors = 1 },
  animations = { enabled = false },
  dwindle = { preserve_split = true },
  master = { new_status = "master" },
  misc = {
    force_default_wallpaper = 0,
    disable_hyprland_logo = true,
  },
  ecosystem = { no_update_news = true },
})

hl.on("hyprland.start", function()
  for _, command in ipairs({
    "librepods --hide",
    browser,
    terminal,
    "discord",
    "thunderbird",
    "t3 --no-browser",
  }) do
    hl.exec_cmd(command)
  end
end)

local function launch_workspace_app()
  local app = workspace_apps[hl.get_active_workspace().id]
  if app then
    hl.exec_cmd(app)
  end
end

local function bind_commands(prefix, commands, options)
  for key, command in pairs(commands) do
    hl.bind(prefix .. key, hl.dsp.exec_cmd(command), options)
  end
end

bind_commands(mod .. " + ", {
  E = "dolphin",
  space = "sirula",
  J = "sioyek --new-window",
  K = "keepassxc",
  W = "systemctl --user start wallpaper.service",
  V = "cliphist list | wofi --dmenu | cliphist decode | wl-copy",
  L = "systemctl suspend",
  S = scripts .. "song_picker.sh",
  R = "mukke toggle",
  P = "hyprpicker -a",
})

bind_commands(mod_shift .. " + ", {
  J = "sioyek --new-window",
  L = "hyprlock",
  A = scripts .. "speaker_switch.sh",
  E = scripts .. "emoji_picker.sh",
  R = "mukke-desktop",
  P = scripts .. "playlist_selection.sh",
})

bind_commands("", {
  PRINT = "hyprshot -m window -m active",
  ["SHIFT + PRINT"] = "hyprshot -m region",
  ["CTRL + PRINT"] = "hyprshot -m region",
})

bind_commands("", {
  XF86AudioRaiseVolume = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+",
  XF86AudioLowerVolume = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-",
  XF86AudioMute = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle",
  XF86AudioMicMute = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle",
  XF86MonBrightnessUp = "brightnessctl s 5%+",
  XF86MonBrightnessDown = "brightnessctl s 5%-",
  KP_Delete = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle",
}, { locked = true, repeating = true })

bind_commands("", {
  XF86AudioNext = "mukke next",
  XF86AudioPause = "mukke toggle",
  XF86AudioPlay = "mukke toggle",
  XF86AudioPrev = "mukke previous",
}, { locked = true })

hl.bind(mod .. " + A", launch_workspace_app)

hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod_shift .. " + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mod .. " + N", hl.dsp.layout("togglesplit"))
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

for workspace = 1, 10 do
  local key = workspace % 10
  hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = workspace }))
  hl.bind(mod_shift .. " + " .. key, hl.dsp.window.move({ workspace = workspace }))
end

hl.window_rule({
  match = { class = "^(mukke)$" },
  float = true,
  center = true,
  size = "monitor_w*0.8 monitor_h*0.8",
})

for class, workspace in pairs({
  ["^(zen)$"] = "1",
  ["^(org.qutebrowser.qutebrowser)$"] = "1",
  ["^(Vivaldi-stable)$"] = "4",
  ["^(org.mozilla.Thunderbird)$"] = "7",
  ["^(discord)$"] = "9",
}) do
  hl.window_rule({ match = { class = class }, workspace = workspace })
end

hl.window_rule({ match = { title = "^(.*Sweet Home 3D)$" }, workspace = "3", tile = true })
