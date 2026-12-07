# XDG base directories
set -gx XDG_CONFIG_HOME "$HOME/.config"
set -gx XDG_DATA_HOME "$HOME/.local/share"
set -gx XDG_STATE_HOME "$HOME/.local/state"
set -gx XDG_CACHE_HOME "$HOME/.cache"

# Nix
if test -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.fish
  source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.fish
end

# Homebrew
if not set -q HOMEBREW_PREFIX; and test -x /opt/homebrew/bin/brew
  /opt/homebrew/bin/brew shellenv fish | source
end

# User executables
fish_add_path --path "$HOME/.local/bin"

# Telemetry opt-out and locale
set -gx DO_NOT_TRACK 1
set -gx LANG en_US.UTF-8

# Android SDK, when installed
if test -d "$HOME/Library/Android/sdk"
  set -gx ANDROID_HOME "$HOME/Library/Android/sdk"
  fish_add_path --path "$ANDROID_HOME/platform-tools" "$ANDROID_HOME/emulator"
end

if status is-interactive
  set -g fish_greeting

  # Abbreviations
  abbr -a ll 'ls -la'
  abbr -a ... 'cd ../..'
  abbr -a .... 'cd ../../..'
  abbr -a ..... 'cd ../../../..'

  # Tool hooks
  if command -q fnm
    fnm env --use-on-cd --shell fish | source
  end
  if command -q devenv
    devenv hook fish | source
  end

  # Prompt settings (github_dark palette)
  set -gx VIRTUAL_ENV_DISABLE_PROMPT 1

  set -g __fish_git_prompt_showdirtystate 1
  set -g __fish_git_prompt_showuntrackedfiles 1
  set -g __fish_git_prompt_showstashstate 1
  set -g __fish_git_prompt_showupstream auto

  set -g __fish_git_prompt_color f85149
  set -g __fish_git_prompt_color_prefix db6d28
  set -g __fish_git_prompt_color_branch db6d28

  set -g __fish_git_prompt_char_upstream_equal ''
  set -g __fish_git_prompt_char_upstream_ahead '⇡'
  set -g __fish_git_prompt_char_upstream_behind '⇣'
  set -g __fish_git_prompt_char_upstream_diverged '⇕'

  # Blank line between command output and the next prompt
  function __prompt_add_newline --on-event fish_postexec
    echo
  end
end
