local fbg_fog_height_falloff = 2500

function OnMsg.LoadGame()
	for view in pairs(CurrentLightmodel) do
		view.fog_height_falloff = fbg_fog_height_falloff
	end

    SetSceneParam(1, "FogHeightFalloff", fbg_fog_height_falloff, 0, 0)
end

function OnMsg.LoadSessionData()
	for view in pairs(CurrentLightmodel) do
		view.fog_height_falloff = fbg_fog_height_falloff
	end

    SetSceneParam(1, "FogHeightFalloff", fbg_fog_height_falloff, 0, 0)
end

-- Clear the cache when loading a new map to prevent jumping to old coordinates
function OnMsg.NewMapLoaded()
	for view in pairs(CurrentLightmodel) do
		view.fog_height_falloff = fbg_fog_height_falloff
	end

    SetSceneParam(1, "FogHeightFalloff", fbg_fog_height_falloff, 0, 0)
end

function OnMsg.InitSessionCampaignObjects()
	for view in pairs(CurrentLightmodel) do
		view.fog_height_falloff = fbg_fog_height_falloff
	end

    SetSceneParam(1, "FogHeightFalloff", fbg_fog_height_falloff, 0, 0)
end

function OnMsg.ApplyModOptions(id)
    if id ~= CurrentModId then return end

    fbg_fog_height_falloff = CurrentModOptions and CurrentModOptions['fbg_fog_height_falloff'] or 2500

    SetSceneParam(1, "FogHeightFalloff", fbg_fog_height_falloff, 0, 0)
end

function OnMsg.BinAssetsLoaded()

    fbg_fog_height_falloff = CurrentModOptions and CurrentModOptions['fbg_fog_height_falloff'] or 2500

    SetSceneParam(1, "FogHeightFalloff", fbg_fog_height_falloff, 0, 0)
end

function OnMsg.DataLoaded()

    fbg_fog_height_falloff = CurrentModOptions and CurrentModOptions['fbg_fog_height_falloff'] or 2500

    SetSceneParam(1, "FogHeightFalloff", fbg_fog_height_falloff, 0, 0)
end