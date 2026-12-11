function yay_installer
    set PACKAGES_NAME $(fish -c yay_packages | fzf -m --preview 'yay -Si {}')
    set ZERO_PACKAGES_TO_INSTALL "There is no packages to install"
    if test "$PACKAGES_NAME" = ""
        echo "$ZERO_PACKAGES_TO_INSTALL"
        while sleep 1
        end
    else if test "$PACKAGES_NAME" = "There is a problem with the network"
        echo "$ZERO_PACKAGES_TO_INSTALL"
        while sleep 1
        end
    else
        printf "Installing "
        printf "$PACKAGES_NAME"
        printf "...\n\n"
        sudo yay -S $PACKAGES_NAME
        echo
        echo FINISHED !
        echo
        while sleep 1
        end
    end
end
