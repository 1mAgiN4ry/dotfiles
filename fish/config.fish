# Environment variables
set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx PAGER less
set -gx MANPAGER less
set -gx BROWSER helium-browser

# XDG and misc
set -gx XCURSOR_PATH $HOME/.local/share/icons
set -gx GNUPGHOME $HOME/.local/share/gnupg
set -gx GRADLE_USER_HOME $HOME/.local/share/gradle
set -gx _JAVA_OPTIONS "-Djava.util.prefs.userRoot=$HOME/.config/java"
set -gx GOPATH $HOME/.local/share/go
set -gx GOMODCACHE $HOME/.cache/go/mod
set -gx ODIN_ROOT "$HOME/.local/bin/Odin/"
set -gx TERMINFO $HOME/.local/share/terminfo
set -gx TERMINFO_DIRS $HOME/.local/share/terminfo:/usr/share/terminfo

fish_add_path -g $HOME/.local/bin/

if status is-interactive
	set fish_greeting

	zoxide init fish --cmd cd | source
end
