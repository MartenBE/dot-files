#!/usr/bin/env zsh

cat << "EOF"
Readline keybindings:

movement:                           deletion

cp myfolder dir/                    cp myfolder dir/
<------|            C-a (line)      -------|            C-u (line)
   <---|            M-b (word)         ----|            C-w (word)
      <|            C-b (char)             |---         M-d
       |>           C-f (char)             |---         M-backspace (word boundary)
       |-->         M-f (word)             |--------    C-k (line)
       |------->    C-e (line)             |            C-d (char)
EOF
