# ble.sh settings (loaded by ble.sh itself)

# Like fish: Tab completes (Tab again walks the menu). The gray suggestion is taken with Right, End or Ctrl+F
# (whole line) or Alt+Right (one word): ble.sh's own defaults, so Tab isn't bound here.

# Up/Down: earlier commands containing what's typed (fish's history search); on an empty line, plain history.
# Up/Down keep stepping through matches, Enter runs the shown command, any other key goes back to editing.
ble-bind -m emacs -f up   'history-search-backward substr:empty=history-move:hide-status:point=end'
ble-bind -m emacs -f down 'history-search-forward substr:empty=history-move:hide-status:point=end'
ble-bind -m nsearch -f RET nsearch/accept-line
ble-bind -m nsearch -f C-m nsearch/accept-line

# Colors: terminal palette numbers, so they follow the matugen Ghostty theme
# (4 primary, 5 secondary, 6 tertiary, 7 text, 8 dim; 1 red stays fixed for errors)
ble-face -s command_builtin   fg=4
ble-face -s command_alias     fg=4
ble-face -s command_function  fg=4
ble-face -s command_file      fg=4
ble-face -s command_keyword   fg=5,bold
ble-face -s command_directory fg=5,underline
ble-face -s filename_directory fg=5,underline
ble-face -s syntax_quoted     fg=6
ble-face -s syntax_quotation  fg=6,bold
ble-face -s syntax_varname    fg=6
ble-face -s syntax_param_expansion fg=6
ble-face -s syntax_comment    fg=8
ble-face -s syntax_error      fg=1,bold
ble-face -s auto_complete     fg=8
