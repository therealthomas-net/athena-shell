# Athena Shell
This is a hyprland shell I am making using quickshell for my personal setup.

### Default Keybinds
- Application Launcher
    - Escape -> Close Launcher
    - Enter or Left Mouse Click -> Open Application
    - Up Arrow or Mouse Wheel Up -> Navigate Up
    - Down Arrow or Mouse Wheel Down -> Nagivate Down
- Global
    - Super + Space -> Toggle App Launcher

### How To Install 
- Run `sudo pacman -S quickshell ttf-iosevka-nerd ttf-material-symbols-variableRun` to install required software and fonts
- Add `hl.bind(vars.mainMod .. " + SPACE", hl.dsp.exec_cmd("qs -p ~/.config/quickshell/athena-shell/ ipc call athenaShell toggleLauncher"))` to your hyprland configuration
- Run `git clone https://github.com/therealthomas-net/athena-shell.git ~/.config/quickshell/athena-shell/`
- Add `hl.exec_cmd("qs -c athena-shell")` to your hyprland config in the **hl.on("hyprland.start", function ()** function
- Start it the first time with `qs -c athena-shell & disown`

# Planning section
---

### Personal Requirements
- Island Based
- Works Mostly off keybinds
- It is minimal
- Easily changable themes
- Configurable (via config files)

### Features
- [ ] Ability to hide Island for gaming
    - [ ] auto-hide on workspaces that has a window open that matches or exceeds desktop vertical resolution
    - [ ] keybind option
    - [ ] toggle autohide and keybind options inside config
- [x] Split sections of code into sorted files to make it easier to read
- [ ] Islands
    - [x] Main
        - [x] ~~workspace selection and preview~~
        - [x] time
        - [x] date
        - [x] ~~wifi~~
        - [ ] ~~battery~~
    - [ ] Media Controller
        - [ ] song cover
        - [ ] source -> clicking focuses the playing source
        - [ ] song name
        - [ ] progress bar
            - [ ] ability to seek in song
            - [ ] built in audio visualizer
            - [ ] song progress time
            - [ ] total song length (maybe song remaining time)
        - [ ] skip forward and back
        - [ ] play and pause (same button acts as toggle)
        - [ ] loop and and mix (if listening to playlist or albulm)
    - [ ] Dashboard
        - [ ] clock
        - [ ] date
        - [ ] battery (if applicable)
            - [ ] dynamic icon display
            - [ ] current percentage
        - [ ] wifi
        - [ ] bluetooth
        - [ ] brightness
        - [ ] volume
    - [ ] Calendar
    - [ ] Notifications
        - [ ] Do not disturb button
        - [ ] Clear button
    - [ ] Power Menu
        - [ ] All options are icons hovering shows option name
        - [ ] Distructive options reqire confirmation (maybe just holding button)
        - [ ] Lock
        - [ ] Logout
        - [ ] Restart
        - [ ] Shutdown
        - [ ] Exit Desktop Environment
    - [ ] Application Launcher
        - [x] shows all applications when first Launched
        - [x] typing in search will filter results based on text
        - [?] amount of shown results are Configurable
        - [?] sorting of shown results are configurable
        - [x] the menu is scrollable to see all results
    - [ ] Pomodoro Timer
        - [ ] Time with progress bar around it 
        - [ ] Start and Stop buttons
        - [ ] Reset Button
    - [ ] Theme Changer
        - [ ] has config for themes
    - [ ] Wallpaper Switcher
        - [ ] works with awww and mpvpaper
        - [ ] takes a still of selected wallpaper for other features such as lockscreen
    - [ ] Lockscreen
        - [ ] background is sourced from wallpaper still
        - [ ] clock
        - [ ] date
        - [ ] enter password
    - [ ] Screen Timeout
        - [ ] its is configurable
            - [ ] time and features can be disabled or changed
        - [ ] logout default 5 mintutes
        - [ ] screen shutoff default 15 mintutes
        - [ ] system sleep default 30 miunutes
