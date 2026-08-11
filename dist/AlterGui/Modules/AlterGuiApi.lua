-- AlterGui Cloud API client (hosted inference for Pro / Pro+)
-- Set AppConfig.ALTERGUI_API_URL when the backend is live.
-- Set AppConfig.ALTERGUI_API_URL when the backend is live; until then BYOK only.
local HttpService = game:GetService("HttpService")

local AppConfig = require(script.Parent.AppConfig)
local LicenseService = require(script.Parent.LicenseService)

export type CloudStatus = {
	configured: boolean,
	licenseValid: boolean?,
	tier: LicenseService.Tier?,
	includedUsd: number?,
	message: string?,
}

local AlterGuiApi = {}

function AlterGuiApi.isConfigured(): boolean
	local url = AppConfig.ALTERGUI_API_URL
	return typeof(url) == "string" and url ~= ""
end

function AlterGuiApi.getStatus(licenseKey: string?): CloudStatus
	if not AlterGuiApi.isConfigured() then
		return {
			message = "AlterGui Cloud is not live yet — check back soon.",
			message = "AlterGui Cloud is not live yet — use your own API key in Settings.",
		}
	end

	local tier = LicenseService.getTier(licenseKey)
	if not LicenseService.isPaidTier(tier) then
		return {
			configured = true,
			licenseValid = false,
			tier = tier,
			message = "AlterGui Cloud requires a Pro or Pro+ license.",
		}
	end

	return {
		configured = true,
		licenseValid = true,
		tier = tier,
		message = string.format("Cloud ready — $%d included credit per cycle.", LicenseService.getCloudIncludedUsd(tier)),
		),
	}
end

function AlterGuiApi.validateLicenseRemote(licenseKey: string): (boolean, LicenseService.Tier?, string?)
	if not AlterGuiApi.isConfigured() then
		return false, nil, "Cloud API URL not configured"
	end

	local normalized = string.upper(string.gsub(licenseKey or "", "%s+", ""))
	if normalized == "" then
		return false, nil, "License key required"
	end

	local url = AppConfig.ALTERGUI_API_URL .. "/v1/license/validate"
	local ok, response = pcall(function()
		return HttpService:RequestAsync({
			Url = url,
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json",
			},
			Body = HttpService:JSONEncode({ licenseKey = normalized }),
		})
	end)

	if not ok then
		return false, nil, "Could not reach AlterGui Cloud"
	end

	if not response.Success then
		return false, nil, "License check failed (" .. tostring(response.StatusCode) .. ")"
	end

	local decodeOk, body = pcall(function()
		return HttpService:JSONDecode(response.Body)
	end)
	if not decodeOk or typeof(body) ~= "table" then
		return false, nil, "Invalid response from AlterGui Cloud"
	end

	if body.valid ~= true then
		return false, nil, body.error or "Invalid license"
	end

	local tier = LicenseService.getTier(normalized)
	return true, tier, nil
end

return AlterGuiApi
