#!/bin/sh
# ============================================================================
# cyrillic-keys.sh - make tmux's letter keys work in the Russian layout
#
# tmux binds characters, not keys. In the Russian layout the C key types с,
# so Ctrl+B, c arrives as Ctrl+B, с, and tmux has no binding for it. This
# script copies each binding on a Danish-layout character to the character
# that the same key types in the Russian layout: c to с, n to т, . to ю.
#
# tmux/tmux.conf runs it on its last line. It copies the keys pressed after
# the prefix and the keys in copy mode, both tmux's own and the ones from
# tmux.conf.
#
# Only characters that the Danish layout never types get a copy: the Cyrillic
# letters and №. A symbol that both layouts type, such as / or %, can sit on
# a different key in each. tmux can't tell which layout sent it, so the
# symbol keeps its one meaning.
#
# The pairs follow the macOS layouts named Danish and Russian.
# ============================================================================

for table in prefix copy-mode-vi; do
    tmux list-keys -T "$table"
done | awk '
BEGIN {
    # The same keys in the same order. \047 is the apostrophe.
    count = split("q w e r t y u i o p a s d f g h j k l z x c v b n m " \
                  "Q W E R T Y U I O P A S D F G H J K L Z X C V B N M " \
                  ". , : ; \047 * ^ #", danish, " ")
    split("й ц у к е н г ш щ з ф ы в а п р о л д я ч с м и т ь " \
          "Й Ц У К Е Н Г Ш Щ З Ф Ы В А П Р О Л Д Я Ч С М И Т Ь " \
          "ю б Ю Б ё Ё Ъ №", russian, " ")
    for (i = 1; i <= count; i++) {
        copy[danish[i]] = russian[i]
    }
}
# A line reads: bind-key -r -T prefix c new-window ...
match($0, /^bind-key +(-r +)?-T +[^ ]+ +/) {
    start = substr($0, 1, RLENGTH)
    rest = substr($0, RLENGTH + 1)
    key = rest
    sub(/ .*/, "", key)
    command = substr(rest, length(key) + 1)
    # tmux prints some keys with a backslash, such as \; and \#.
    sub(/^\\/, "", key)
    if (key in copy) {
        print start copy[key] command
    }
}' | tmux source-file -
