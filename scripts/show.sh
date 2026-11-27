#!/bin/zsh
# Reload + focus an existing Chrome tab showing this deck; open a new one only if none exists.
# Usage: scripts/show.sh [slide#]   (slide# optional, e.g. 5 → #5; omitted keeps the tab's current slide)
dir="${0:A:h:h}"
url="file://$dir/index.html"
slide="$1"
osascript - "$url" "$slide" <<'APPLESCRIPT'
on run argv
  set base to item 1 of argv
  set slide to item 2 of argv
  tell application "Google Chrome"
    repeat with w in windows
      set n to count of tabs of w
      repeat with i from 1 to n
        set t to tab i of w
        set u to ""
        try
          set u to URL of t
        end try
        if u starts with base then
          if slide is not "" then
            set URL of t to base & "#" & slide
          end if
          tell t to reload
          set active tab index of w to i
          set index of w to 1
          activate
          return "focused existing tab"
        end if
      end repeat
    end repeat
    if slide is not "" then
      open location base & "#" & slide
    else
      open location base
    end if
    activate
    return "opened new tab"
  end tell
end run
APPLESCRIPT
