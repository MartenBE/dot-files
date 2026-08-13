function keys --description 'Show readline/keybinding cheat sheet'
    echo 'Readline keybindings:

movement:                           deletion

cp myfolder dir/                    cp myfolder dir/
<------|            C-a (line)      -------|            C-u (line)
   <---|            M-b (word)         ----|            C-w (word)
      <|            C-b (char)             |---         M-d
       |>           C-f (char)             |---         M-backspace (word boundary)
       |-->         M-f (word)             |--------    C-k (line)
       |------->    C-e (line)             |            C-d (char)'
end

function mkcd --description 'Create a directory and cd into it'
    mkdir -p "$argv[1]" && cd "$argv[1]"
end

function up --description 'cd up N directories (default 1)'
    set -l count $argv[1]
    test -n "$count"; or set count 1

    set -l up_path
    for i in (seq 1 $count)
        set up_path "../$up_path"
    end

    cd "$up_path"
end

function hex_to_xterm --description 'Convert a #rrggbb hex color to "r;g;b" decimal'
    set -l hex $argv[1]

    # Remove leading #
    set hex (string replace -r '^#' '' -- $hex)

    # Validate length
    if test (string length -- $hex) -ne 6
        echo "Invalid hex color: $argv[1]"
        return 1
    end

    # Extract RGB components
    set -l r (string sub -s 1 -l 2 -- $hex)
    set -l g (string sub -s 3 -l 2 -- $hex)
    set -l b (string sub -s 5 -l 2 -- $hex)

    # Convert to decimal
    printf "%d;%d;%d" 0x$r 0x$g 0x$b
end

function hash_folder --description 'Hash every file in a folder as one combined digest'
    set -l input_folder $argv[1]
    set -l hash_command $argv[2]
    test -n "$hash_command"; or set hash_command sha256sum

    echo "Hashing folder: \"$input_folder\" using \"$hash_command\""

    # pushd/popd instead of a real subshell (fish functions don't get one for
    # `cd`), but the net effect is the same: the caller's directory is
    # untouched, and find's relative paths are anchored at $input_folder.
    pushd "$input_folder"
    find . -type f -exec "$hash_command" {} \; | sort | $hash_command
    popd
end

function extract --description 'Extract an archive based on its extension'
    switch $argv[1]
        case '*.tar.gz' '*.tgz'
            tar -xzf "$argv[1]"
        case '*.tar.bz2' '*.tbz2'
            tar -xjf "$argv[1]"
        case '*.zip'
            unzip "$argv[1]"
        case '*.rar'
            unrar x "$argv[1]"
        case '*'
            echo 'Unknown archive format'
    end
end
