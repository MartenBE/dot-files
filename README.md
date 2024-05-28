# README #

## Installation

```console
cd ~
git clone git@gitlab.com:MartenBE/dot-files.git .dotfiles
cd .dotfiles
rm ../.bash{_profile,rc}
stow --dir "${HOME}/.dotfiles" --target "${HOME}" --verbose .
```

## Difference between `.bashrc` and `.bash_profile`

> .bash_profile is read and executed when Bash is invoked as an interactive login shell, while .bashrc is executed for an interactive non-login shell.
>
> Use .bash_profile to run commands that should run only once, such as customizing the $PATH environment variable .
>
> Put the commands that should run every time you launch a new shell in the .bashrc file. This include your aliases and functions , custom prompts, history customizations , and so on.
>
> Typically, ~/.bash_profile contains lines like below that source the .bashrc file. This means each time you log in to the terminal, both files are read and executed.
>
> if [ -f ~/.bashrc ]; then
> 	. ~/.bashrc
> fi
>
> Most Linux distributions are using ~/.profile instead of ~/.bash_profile. The ~/.profile file is read by all shells, while ~/.bash_profile only by Bash.

https://linuxize.com/post/bashrc-vs-bash-profile/

> Generally, environment variables are put into .bash_profile. Since the interactive login shell is the first shell, all the default settings required for the environment setup are put in .bash_profile. Consequently,  they are set only once but inherited in all child shells.
>
> Likewise, aliases and functions are put into .bashrc to ensure that these are loaded every time a shell is launched from within the existing environment.

https://www.baeldung.com/linux/bashrc-vs-bash-profile-vs-profile

