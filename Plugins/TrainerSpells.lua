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

Skillet.TSPlugin = {}

local plugin = Skillet.TSPlugin
local L = Skillet.L

plugin.options =
{
	type = 'group',
	name = "TrainerSpells",
	order = 1,
	args = {
		enabled = {
			type = "toggle",
			name = L["Enabled"],
			get = function()
				return Skillet.db.profile.plugins.TS.enabled
			end,
			set = function(self,value)
				Skillet.db.profile.plugins.TS.enabled = value
				if value then
					plugin.OnInitialize()
				elseif plugin.TSButton then
					Skillet:RemoveButtonFromTradeskillWindow(plugin.TSButton)
				end
				Skillet:UpdateTradeSkillWindow()
			end,
			width = "double",
			order = 1
		},
	},
}

function plugin.OnInitialize()
	if not Skillet.db.profile.plugins.TS then
		Skillet.db.profile.plugins.TS = {}
		Skillet.db.profile.plugins.TS.enabled = true
	end
	if not plugin.TSButton then
		plugin.TSButton = CreateFrame("Button", nil, nil, "UIPanelButtonTemplate")
		plugin.TSButton:SetSize(80, 20)
		plugin.TSButton:RegisterForClicks("LeftButtonUp")
		plugin.TSButton:SetText(L["Trainer Spells"])
		plugin.TSButton:SetScript("OnClick", function(self, mouseButton, isDown)
			if TrainerSpells_OpenProfessions and Skillet.db.profile.plugins.TS.enabled then
				TrainerSpells_OpenProfessions()
			end
		end)
	end
	if Skillet.db.profile.plugins.TS.enabled and C_AddOns.IsAddOnLoaded("TrainerSpells") then
		Skillet:AddButtonToTradeskillWindow(plugin.TSButton)
	end
	Skillet:AddPluginOptions(plugin.options)
end

function plugin.GetExtraText(skill, recipe)
end

Skillet:RegisterDisplayDetailPlugin("TSPlugin")
