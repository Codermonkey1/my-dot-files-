local copilotHeld = false

hl.bind("SUPER + SHIFT + code:201", function()
    copilotHeld = true
end)

hl.bind("SUPER + SHIFT + code:201", function()
    copilotHeld = false
end, { release = true })

hl.bind("SUPER + SHIFT + Escape", function()
    if copilotHeld then
        copilotHeld = false
        hl.exec_cmd("systemctl poweroff")
    end
end)
