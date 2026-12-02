use AppleScript version "2.4"
use framework "AppKit" -- to call "current application's NSScreen's screens()"
use scripting additions

on centerActiveWindow()
    -- Center the frontmost (active) window on the main screen and resize to a fraction of the screen.
    -- Use LOGICAL (point) resolution so it matches System Events' window position/size.

    -- Configurable: window size as ratio of screen (1.0 = 100%, 0.7 = 70%)
    set sizeRatio to 0.8

    set focusedId to (do shell script "aerospace list-monitors --focused --format '%{monitor-appkit-nsscreen-screens-id}'") as integer
    set screenList to current application's NSScreen's screens()
    set primaryFrame to (screenList's objectAtIndex:0)'s frame()
    set focusedFrame to (screenList's objectAtIndex:(focusedId - 1))'s frame()
    set screenWidth to item 1 of item 2 of focusedFrame
    set screenHeight to item 2 of item 2 of focusedFrame
    set screenX to item 1 of item 1 of focusedFrame
    set screenY to (item 2 of item 2 of primaryFrame) - ((item 2 of item 1 of focusedFrame) + screenHeight)

    -- Target dimensions (some apps may enforce min/max size)
    set targetWidth to (screenWidth * sizeRatio) as integer
    set targetHeight to (screenHeight * sizeRatio) as integer

    tell application "System Events"
        set frontProc to first process whose frontmost is true
        set appName to name of frontProc
        set frontWindow to front window of frontProc

        -- Resize then center (order can matter for some apps)
        set size of frontWindow to {targetWidth, targetHeight}

        set centerX to screenX + (screenWidth - targetWidth) / 2
        set centerY to screenY + (screenHeight - targetHeight) / 2
        set position of frontWindow to {centerX, centerY}
    end tell

    set notifTitle to "Centered: " & appName
    set notifMessage to "Window centered and resized to " & ((sizeRatio * 100) as integer) & "% of screen."
    -- do shell script "terminal-notifier -title " & quoted form of notifTitle & " -message " & quoted form of notifMessage
end centerActiveWindow


on run {param}
    set result to do shell script "aerospace-scratchpad show " & param
    -- result either contains "action=to-workspace" or "action=to-scratchpad"

    if result contains "action=to-scratchpad" then
        return
    end if

    centerActiveWindow()
end run

-- vim: commentstring=--\ %s:
