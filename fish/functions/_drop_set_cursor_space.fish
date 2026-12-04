function _drop_set_cursor_space --description 'Remove the space left after the cursor by a --set-cursor abbreviation'
    # When an abbreviation with --set-cursor is expanded by pressing space,
    # the space ends up after the cursor, which prevents autosuggestions.
    set -l buf (commandline | string collect)
    set -l pos (commandline -C)
    if test $pos -eq (math (string length -- "$buf") - 1)
        and string match -qr -- '[^ ] $' "$buf"
        commandline -- (string sub -e -1 -- "$buf")
        commandline -C $pos
    end
end
