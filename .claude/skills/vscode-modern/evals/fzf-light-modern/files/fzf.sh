# fzf setup, sourced from ~/.bashrc
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"

export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border=rounded --info=inline
  --color=fg:#000000,fg+:#000000,bg:#ffffff,bg+:#e8e8e8
  --color=hl:#008000,hl+:#af00db,info:#af00db,marker:#af00db
  --color=prompt:#af00db,spinner:#af00db,pointer:#af00db,header:#008000
  --color=border:#000000,label:#af00db,query:#000000'

eval "$(fzf --bash)"
