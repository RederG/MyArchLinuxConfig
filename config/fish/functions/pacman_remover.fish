function pacman_remover
    set PACKAGES_TO_REMOVE $(pacman -Qq | fzf -m --preview 'pacman -Qi {}')
    set ZERO_PACKAGE_TO_REMOVE "There is no package to remove"
    if test "$PACKAGES_TO_REMOVE" = ""
        echo "$ZERO_PACKAGE_TO_REMOVE"
        while sleep 1
        end
    else
        printf "Removing "
        printf "$PACKAGES_TO_REMOVE"
        printf "...\n\n"
        sudo pacman -Rs $PACKAGES_TO_REMOVE
        echo
        echo FINISHED !
        echo
        while sleep 1
        end
    end
end
