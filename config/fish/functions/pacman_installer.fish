function pacman_installer
    set PACKAGES_NAME $(pacman -Slq | fzf -m --preview 'pacman -Si {}')
    set ZERO_PACKAGE_TO_INSTALL "There is no package to install"
    if test "$PACKAGES_NAME" = ""
        echo "$ZERO_PACKAGE_TO_INSTALL"
        while sleep 1
        end
    else
        printf "Installing "
        printf "$PACKAGES_NAME"
        printf "...\n\n"
        sudo pacman -S $PACKAGES_NAME
        echo
        echo FINISHED !
        echo
        while sleep 1
        end
    end
end
