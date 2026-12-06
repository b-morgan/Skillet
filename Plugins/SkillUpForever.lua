local addonName,addonTable = ...
local DA = LibStub("AceAddon-3.0"):GetAddon("Skillet") -- for DebugAids.lua
--[[
Skillet: A tradeskill window replacement.

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program.  If not, see <http://www.gnu.org/licenses/>.
]]--

Skillet.SUFPlugin = {}

local plugin = Skillet.SUFPlugin
local L = Skillet.L

plugin.options =
{
	type = 'group',
	name = "SkillUpForever",
	order = 1,
	args = {
		enabled = {
			type = "toggle",
			name = L["Enabled"],
			get = function()
				return Skillet.db.profile.plugins.SUF.enabled
			end,
			set = function(self,value)
				Skillet.db.profile.plugins.SUF.enabled = value
				if value then
					plugin.OnInitialize()
				elseif plugin.SUFButton then
					Skillet:RemoveButtonFromTradeskillWindow(plugin.SUFButton)
				end
				Skillet:UpdateTradeSkillWindow()
			end,
			width = "double",
			order = 1
		},
		page = {
			type = "select",
			name = "Page",
			desc = "SkillUp Page to open",
			order = 1,
			get = function() 
				return Skillet.db.profile.plugins.SUF.page
			end,
			set = function(_, value)
				Skillet.db.profile.plugins.SUF.page = value
			end,
			values = {
			[1] = L["Last"], 
			[2] = L["Route"],
			[3] = L["Buffs"],
			[4] = L["Gear"],
			},
			width = 0.5,
			style = "radio", -- "dropdown"
			order = 2
		},
	},
}

function plugin.OnInitialize()
	if not Skillet.db.profile.plugins.SUF then
		Skillet.db.profile.plugins.SUF = {}
		Skillet.db.profile.plugins.SUF.enabled = true
	end
	if not plugin.SUFButton then
		plugin.SUFButton = CreateFrame("Button", nil, nil, "UIPanelButtonTemplate")
		plugin.SUFButton:SetSize(80, 20)
		plugin.SUFButton:RegisterForClicks("LeftButtonUp")
		plugin.SUFButton:SetText(L["Skill Up"])
		plugin.SUFButton:SetScript("OnClick", function(self, mouseButton, isDown)
			local page = Skillet.db.profile.plugins.SUF.page
			Skillet:EnableBlizzardFrame()
			print("page = "..tostring(page))
			if not page or page == 1 then
				SkillUpForever.API.Open()
			elseif page == 2 then
				SkillUpForever.API.Open("route")
			elseif page == 3 then
				SkillUpForever.API.Open("buffs")
			elseif page == 4 then
				SkillUpForever.API.Open("gear")
			end
		end)
	end
	if Skillet.db.profile.plugins.SUF.enabled and C_AddOns.IsAddOnLoaded("SkillUpForever") then
		Skillet:AddButtonToTradeskillWindow(plugin.SUFButton)
	end
	Skillet:AddPluginOptions(plugin.options)
end

function plugin.GetExtraText(skill, recipe)
end

Skillet:RegisterDisplayDetailPlugin("SUFPlugin")
