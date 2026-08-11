-- Plugin-scoped persistence via plugin:GetSetting / SetSetting (NOT game DataStores)
local PluginSettings = {}

local pluginRef: Plugin? = nil

function PluginSettings.init(plugin: Plugin)
	pluginRef = plugin
end

function PluginSettings.get(key: string): any
	if pluginRef == nil then
		return nil
	end
	return pluginRef:GetSetting(key)
end

function PluginSettings.set(key: string, value: any)
	if pluginRef == nil then
		return
	end
	pluginRef:SetSetting(key, value)
end

function PluginSettings.clear(key: string)
	if pluginRef == nil then
		return
	end
	pluginRef:SetSetting(key, nil)
end

return PluginSettings
