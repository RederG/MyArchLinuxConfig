function yay_packages
    if yay -Slq 2> /dev/null
    else
        echo "There is a problem with the network"
    end
end
