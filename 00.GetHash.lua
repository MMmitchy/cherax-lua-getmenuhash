---@diagnostic disable

local lastLoggedHash = nil

Script.RegisterLooped(function()
    -- Check if the left mouse button is clicked
    if ImGui.IsMouseClicked(0) then
        -- Get the feature currently being hovered by the mouse
        local feat = FeatureMgr.GetHoveredFeature()
        
        -- Ensure feat is valid (not nil) before accessing it
        if feat ~= nil then
            -- Use the API methods to get the data
            local h = feat:GetHash()
            local n = feat:GetName(true) -- 'true' enables translation
            
            -- Only log if the hash has changed to prevent log spamming
            if h ~= lastLoggedHash then
                lastLoggedHash = h
                
                -- Log the information
                Logger.Log(eLogColor.LIGHTGREEN, "[HashReader]", 
                    "Hash: " .. tostring(h) .. " | Name: " .. tostring(n))
                
                -- Copy the hash to the clipboard
                pcall(ImGui.SetClipboardText, tostring(h))
            end
        end
    end
    
    -- Yield to prevent performance issues
    Script.Yield()
end)