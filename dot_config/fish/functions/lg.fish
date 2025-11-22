function lg
    set -x LAZYGIT_NEW_DIR_FILE ~/.lazygit/newdir

    lazygit $argv

    if test -f $LAZYGIT_NEW_DIR_FILE
        set new_dir (cat $LAZYGIT_NEW_DIR_FILE)

        if not string match -q "$new_dir*" $PWD
            cd $new_dir
        end

        rm -f $LAZYGIT_NEW_DIR_FILE >/dev/null
    end
end
