# Ctrl+Right / Ctrl+Left -> move by word
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word

# Ctrl+F -> fzf file picker (no hidden files), defined in fzf.zsh
bindkey '^F' _fzf_file_no_hidden

# Ctrl+\ -> toggle autosuggestions
bindkey '^\' autosuggest-toggle

# Up/Down -> history substring search
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey '^[OA' history-substring-search-up
bindkey '^[OB' history-substring-search-down