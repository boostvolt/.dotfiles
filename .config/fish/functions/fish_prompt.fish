function fish_prompt --description 'Native Fish prompt with github_dark palette'
  set -l last_status $status

  # Working directory (up to 4 full segments)
  set_color --bold 4493f8
  printf '%s' (prompt_pwd -D 4)
  set_color normal

  # Git branch and status
  fish_git_prompt '  %s'

  # Active Nix / devenv shell
  if set -q IN_NIX_SHELL
    set_color 4493f8
    printf ' 󱄅 %s' "$IN_NIX_SHELL"
    set_color normal
  end

  # Active Python virtualenv
  if set -q VIRTUAL_ENV
    set_color d29922
    printf '  %s' (path basename "$VIRTUAL_ENV")
    set_color normal
  end

  # Command duration (shown when >= 2s)
  if test -n "$CMD_DURATION"; and test "$CMD_DURATION" -ge 2000
    set -l total_s (math --scale=0 "$CMD_DURATION / 1000")
    set -l mins (math --scale=0 "$total_s / 60")
    set -l secs (math "$total_s % 60")
    set_color d29922
    if test "$mins" -gt 0
      printf ' %dm%ds' "$mins" "$secs"
    else
      printf ' %ds' "$secs"
    end
    set_color normal
  end

  # Second line: prompt symbol
  printf '\n'
  if test $last_status -eq 0
    set_color 3fb950
  else
    set_color f85149
  end
  printf '❯ '
  set_color normal
end
