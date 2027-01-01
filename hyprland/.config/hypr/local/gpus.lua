-- GPUs: managed by lyne (lyne gpu order). Read when Hyprland starts: a new
-- order applies at the next login. The first GPU renders; GPUs left out
-- aren't used (monitors plugged into them stay dark). The paths come from
-- /etc/udev/rules.d/90-lyne-gpus.rules.

local order = {
    { path = "/dev/dri/intel-igpu" }, -- Intel UHD Graphics
    { path = "/dev/dri/nvidia-dgpu", nvidia = true }, -- NVIDIA GeForce RTX 4050 Max-Q / Mobile
}

local spare = {
}

local laptop = true

-- A reload: Hyprland picked its GPUs at login and keeps them, so the
-- choice below runs once per session
local list = {}
local current = os.getenv("AQ_DRM_DEVICES")
if current and current ~= "" then
    for path in current:gmatch("[^:]+") do
        list[#list + 1] = path
    end
else
    -- Which GPUs are present, and which have a monitor plugged in: a GPU
    -- turned off in the firmware or a missing udev rule would otherwise
    -- leave Aquamarine without any GPU. (popen: the status of os.execute is
    -- lost, Hyprland reaps its children)
    local paths = {}
    for _, gpu in ipairs(order) do
        paths[#paths + 1] = gpu.path
    end
    for _, gpu in ipairs(spare) do
        paths[#paths + 1] = gpu.path
    end
    local found
    local probe = io.popen("for d in " .. table.concat(paths, " ") .. "; do [ -e \"$d\" ] || continue; c=$(readlink -f \"$d\"); c=${c##*/}; s=0; "
        .. "for f in /sys/class/drm/\"$c\"-*/status; do [ \"$(cat \"$f\" 2>/dev/null)\" = connected ] && s=1; done; echo \"$d $s\"; done")
    if probe then
        found = {}
        for path, monitor in probe:read("a"):gmatch("(%S+) (%d)") do
            found[path] = monitor == "1"
        end
        probe:close()
    end
    for _, gpu in ipairs(order) do
        if not found or found[gpu.path] ~= nil then
            list[#list + 1] = gpu.path
        end
    end
    -- The first GPU renders, but on a laptop one without a monitor (the
    -- dedicated GPU away from the external monitor) only renders for the
    -- built-in screen on the other GPU: the first GPU with a monitor takes
    -- its place, from the order or else from the other GPUs
    if laptop and found and #list > 0 and not found[list[1]] then
        local pick
        for i, path in ipairs(list) do
            if found[path] then
                pick = i
                break
            end
        end
        if pick then
            table.insert(list, 1, table.remove(list, pick))
        else
            for _, gpu in ipairs(spare) do
                if found[gpu.path] then
                    table.insert(list, 1, gpu.path)
                    break
                end
            end
        end
    end
end
if #list > 0 then
    hl.env("AQ_DRM_DEVICES", table.concat(list, ":"))
end

-- On a hybrid laptop apps follow the GPU that renders: the NVIDIA
-- variables only when NVIDIA renders (prime-run <app> otherwise)
if laptop and #list > 0 then
    for _, group in ipairs({ order, spare }) do
        for _, gpu in ipairs(group) do
            if gpu.path == list[1] and gpu.nvidia then
                hl.env("LIBVA_DRIVER_NAME", "nvidia")
                hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
                hl.env("NVD_BACKEND", "direct")
            end
        end
    end
end

lyne_gpus_file = "0000:00:02.0 0000:01:00.0"
