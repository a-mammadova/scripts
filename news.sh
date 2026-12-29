FEED="https://hnrss.org/frontpage"

curl -s "$FEED" |
    while IFS= read -r line; do
        case "$line" in
            *"<![CDATA["*)
                title="${line#*<![CDATA[}"
                title="${title%%]]>*}"
                printf '\n%s\n' "$title"
                ;;
            *"<link>"*)
                link="${line#*<link>}"
                link="${link%%</link>*}"
                printf '    %s\n' "$link"
                ;;
        esac
    done


