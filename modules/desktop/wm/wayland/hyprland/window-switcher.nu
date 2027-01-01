#!/usr/bin/env nu
def main [] {
    let windows = (
        hyprctl -j clients
        | from json
        | where mapped
        | sort-by {|w| $w.focusHistoryID == 0 } focusHistoryID
    )

    let index = try {
        $windows
        | each {|window|
            let label = $"($window.class) — ($window.title)"
              | str replace -ar '[[:cntrl:]]' ' '

            $"($label)\u{0000}icon\u{001f}($window.class),application-x-executable"
        }
        | str join "\n"
        | fuzzel --dmenu --index --no-run-if-empty
        | str trim
        | into int
    }

    if $index == null or $index < 0 { return }
    let address = $windows | get -o $index | get -o address
    if $address != null {
        hyprctl dispatch $"hl.dsp.focus\({ window = 'address:($address)' }\)"
    }
}