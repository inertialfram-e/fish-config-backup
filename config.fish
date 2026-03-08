if status is-interactive
    # Commands to run in interactive sessions can go here
    
    # Aliases & Abbreviations
    abbr -a ll 'eza -lha --icons --git'
    abbr -a la 'eza -A --icons'
    abbr -a ls 'eza --icons'
    abbr -a cat 'bat'
    abbr -a g 'gemini'
    abbr -a nv 'nvim'
    abbr -a .. 'cd ..'
    abbr -a ... 'cd ../..'
    abbr -a ff 'fzf'
    abbr -a v 'nvim'

    # Auto-start Zellij
    if not set -q ZELLIJ
        zellij
    end

    # Keybindings for Autosuggestions in Zellij
    function fish_user_key_bindings
        bind \e\[C forward-char
        bind \e\[1\;5C forward-word
        bind \cf forward-char
    end

    # FZF Integration
    if type -q fzf
        fzf --fish | source
    end

    # Starship Prompt
    if type -q starship
        starship init fish | source
    end
end
