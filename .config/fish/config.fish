#!/usr/bin/env fish

if status is-interactive
    # Commands to run in interactive sessions can go here.

    function fish_greeting
        # No MOTD.
    end

    function fish_title
        # Do not change the terminal title.
    end

    # "fish" at the prompt, the command name while something is running.
    # TODO: double check this.
    function fish_tab_title
        function fish_title
            echo (string replace -r '^.*/' '' -- (status current-command))
        end
    end
end
