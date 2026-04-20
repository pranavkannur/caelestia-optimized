# Enhanced Fish Interface

# 1. FZF Integration
# Ensure fzf key bindings are enabled
if command -v fzf >/dev/null
    # The vendor function should be loaded, but we'll explicitly call it to be sure
    fzf_key_bindings 2>/dev/null
end

# 2. Modern Syntax Highlighting Colors
# These colors work well with most dark themes
set -g fish_color_normal brwhite
set -g fish_color_command ff87af --bold # Blush Pink
set -g fish_color_quote ffffaf # Pale Yellow
set -g fish_color_redirection d75fdf # Purple
set -g fish_color_end d75fdf
set -g fish_color_error ff5f5f --bold # Red
set -g fish_color_param 5fafff # Sky Blue
set -g fish_color_comment 8a8a8a # Grey
set -g fish_color_match --background=brblue
set -g fish_color_selection white --bold --background=brblack
set -g fish_color_search_match bryellow --background=brblack
set -g fish_color_history_current --bold
set -g fish_color_operator 00afaf
set -g fish_color_escape 00afaf
set -g fish_color_cwd green
set -g fish_color_cwd_root red
set -g fish_color_valid_path --underline
set -g fish_color_autosuggestion 555 # Dimmed grey for better contrast

# 3. Powerful Abbreviations
# Git
abbr -a g 'git'
abbr -a gp 'git push'
abbr -a gpl 'git pull'
abbr -a gst 'git status'
abbr -a gco 'git checkout'
abbr -a gcb 'git checkout -b'
abbr -a ga 'git add'
abbr -a gaa 'git add --all'
abbr -a gc 'git commit -m'
abbr -a gca 'git commit --amend'
abbr -a gl 'git log --oneline --graph --decorate'

# System
abbr -a .. 'cd ..'
abbr -a ... 'cd ../..'
abbr -a .... 'cd ../../..'
abbr -a c 'clear'
abbr -a h 'history'
abbr -a j 'jobs'
if command -v nvim >/dev/null
    abbr -a v 'nvim'
    abbr -a sv 'sudo nvim'
else if command -v micro >/dev/null
    abbr -a v 'micro'
    abbr -a sv 'sudo micro'
else
    abbr -a v 'vi'
    abbr -a sv 'sudo vi'
end

# Package Manager (Pacman/Paru)
if command -v paru >/dev/null
    abbr -a p 'paru'
    abbr -a pi 'paru -S'
    abbr -a pr 'paru -Rns'
    abbr -a pu 'paru -Syu'
    abbr -a ps 'paru -Ss'
else
    abbr -a p 'sudo pacman'
    abbr -a pi 'sudo pacman -S'
    abbr -a pr 'sudo pacman -Rns'
    abbr -a pu 'sudo pacman -Syu'
    abbr -a ps 'pacman -Ss'
end

# 4. Auto-LS on directory change
# This uses 'eza' if available, otherwise falls back to 'ls'
function __auto_ls --on-variable PWD
    status is-interactive || return
    if command -v eza >/dev/null
        eza --icons --group-directories-first -1
    else
        ls -F
    end
end

# 5. Enhanced History Search with FZF
# This overrides the default Ctrl+R if fzf is available
if command -v fzf >/dev/null
    function fish_user_key_bindings
        bind \cr 'history_fzf_search'
    end

    function history_fzf_search
        history | fzf --height 40% --layout=reverse --border --inline-info --query=(commandline) | read -l result
        if test -n "$result"
            commandline -r $result
        end
        commandline -f repaint
    end
end
