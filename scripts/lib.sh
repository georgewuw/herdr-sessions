# Shared by install.sh and uninstall.sh (sourced, not run).

# Herdr's home is the same on every OS: ~/.config/herdr-app (HERDR_APP_HOME overrides).
APP_HOME="${HERDR_APP_HOME:-$HOME/.config/herdr-app}"
LAYOUT="Sessions"
# The picture the card draws; the layout names it in its root `preview` field.
PREVIEW="$LAYOUT.svg"
MODS=(hs-tabs hs-sessions hs-favorites)
# Dropped into everything installed from here, so a later install or uninstall
# can tell our files from the user's own.
MARKER=".herdr-sessions"

is_ours() {
  [ -e "$1/$MARKER" ] || [ -e "$(dirname "$1")/.$LAYOUT.installed" ]
}
