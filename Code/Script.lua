if rawget(_G, "fbg_OriginalFogHeightFalloff") == nil then
	fbg_OriginalFogHeightFalloff = {}
end

local function ApplyFogMultiplier()
	local multiplier = CurrentModOptions and CurrentModOptions:GetProperty("fbg_fog_height_multiplier") or "1"
	multiplier = tonumber(multiplier) or 1
	
	for id, preset in pairs(LightmodelPresets) do
		if not fbg_OriginalFogHeightFalloff[id] then
			fbg_OriginalFogHeightFalloff[id] = preset.fog_height_falloff
		end
		preset.fog_height_falloff = fbg_OriginalFogHeightFalloff[id] * multiplier
	end
	
	if CurrentLightmodel then
		for view, lm in pairs(CurrentLightmodel) do
			if lm then
				SetSceneParam(view, "FogHeightFalloff", lm.fog_height_falloff, 0, 0)
			end
		end
	end
end

function OnMsg.DataLoaded()
	ApplyFogMultiplier()
end

function OnMsg.ApplyModOptions(id)
	if id ~= CurrentModId then return end
	ApplyFogMultiplier()
end

-- Fallback for scenarios where presets might be reloaded
function OnMsg.BinAssetsLoaded()
	ApplyFogMultiplier()
end
