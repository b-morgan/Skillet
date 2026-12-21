local addonName,addonTable = ...
local DA = _G[addonName] -- for DebugAids.lua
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

Skillet.NewsName = "Skillet News"
Skillet.NewsData = {
	{	version = "5.74",
		data = {
			{	name = "Changes",
				data = {
					{ header = "ShoppingList", body = "Update DisplayShoppingList (pull request #166)" },
				},
			},
		},
	},
	{	version = "5.73",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Update TOC for 16002, 120200" },
					{ header = "Data", body = "Remove unlearned professions" },
					{ header = "Ignored", body = "Adjust column widths" },
				},
			},
			{	name = "Forever",
				data = {
					{ header = "Queuing", body = "Reagents from bags only\nSkipping message shows have as bags||both" },
				},
			},
		},
	},
	{	version = "5.72",
		data = {
			{	name = "Changes",
				data = {
					{ header = "UI", body = "More changes to frame resize code, issue #164" },
					{ header = "Plugins", body = "Update Auctionator, issue #163" },
				},
			},
		},
	},
	{	version = "5.71",
		data = {
			{	name = "Changes",
				data = {
					{ header = "UI", body = "Change frame resize code" },
					{ header = "ShoppingList", body = "Add optional AH costs\nRework column width calculations" },
					{ header = "Data", body = "Add Profession name translations, issue #160" },
					{ header = "Plugins", body = "Update Auctionator, issue #161" },
				},
			},
			{	name = "Forever",
				data = {
					{ header = "Plugins", body = "Add TrainerSpells\nAdd SkillUpForever" },
				},
			},
		},
	},
	{	version = "5.70",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Plugins", body = "Adjust debugs" },
					{ header = "Professions", body = "Fill profession ranks in ScanPlayerTradeSkills" },
					{ header = "UI", body = "Fix issue #157, UI not showing" },
				},
			},
			{	name = "Forever",
				data = {
					{ header = "Queuing", body = "Fix for issue #149 and #150" },
				},
			},
		},
	},
	{	version = "5.69",
		data = {
			{	name = "Changes",
				data = {
					{ header = "UI", body = "Fix Enchant tooltips (issues #148, #151)" },
					{ header = "Plugins", body = "Update Oribos Exchange plugin\nUpdate Auctionator plugin" },
					{ header = "Queuing", body = "Fix double counting (issue #147)" },
				},
			},
			{	name = "Forever",
				data = {
					{ header = "UI", body = "Separate bag and bank counts (issue #141)" },
					{ header = "Plugins", body = "Add MissingTradeSkillsList plugin" },
					{ header = "Legacy", body = "Add 'Working Overtime' support via SkillUpForever addon" },
				},
			},
			{	name = "New Features",
				data = {
					{ header = "Merchants", body = "Add NotVendorItems table and code (to fix LibPeriodicTable errors" },
				},
			},
		},
	},
	{	version = "5.68",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Data", body = "Update skillLevel tables" },
				},
			},
		},
	},
	{	version = "5.67",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Data", body = "Update skillLevel tables" },
					{ header = "UI", body = "Update Tooltip code" },
				},
			},
		},
	},
	{	version = "5.66",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Plugins", body = "Skillet/Skillet-Classic compatibility" },
					{ header = "Global", body = "Talebound compatibility" },
					{ header = "Merchants", body = "Check for insuffient funds" },
					{ header = "Bindings", body = "Add keybindings" },
					{ header = "UI", body = "Clean up Tooltip code" },
				},
			},
			{	name = "Forever",
				data = {
					{ header = "Enchanting", body = "Queue Enchants with count > 1 individually" },
					{ header = "Poisons", body = "Add Poisons (rogues only) tradeskill" },
				},
			},
		},
	},
	{	version = "5.65",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Plugins", body = "Fix Auctionator (add C_Item.)\nAdd AuctionDB (AHDB)" },
				},
			},
		},
	},
	{	version = "5.64",
		data = {
			{	name = "Forever",
				data = {
					{ header = "Global", body = "Player names default to 'First Second' unless 'Use first name only' option is checked." },
					{ header = "UI", body = "Make ProfessionsFrame scaling an option as the frame can now actually be hidden" },
				},
			},
			{	name = "Retail",
				data = {
					{ header = "Global", body = "No functional changes" },
				},
			},
		},
	},
	{	version = "5.63",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Initialization", body = "Fix deleting saved options" },
					{ header = "UI", body = "Fix recipe tooltip\nFix queue entry" },
				},
			},
		},
	},
	{	version = "5.62",
		data = {
			{	name = "Retail",
				data = {
					{ header = "TOC", body = "Update TOC for 120100" },
					{ header = "Data", body = "Update scroll tables" },
				},
			},
			{	name = "Forever",
				data = {
					{ header = "UI", body = "'/skillet scaleframe' changed to '/skillet scalesmall'\n'/skillet scalelarge' added" },
				},
			},
			{	name = "Both",
				data = {
					{ header = "UI", body = "Fix Enchant icons\nFix tooltips" },
					{ header = "Data", body = "Update skillLevel tables" },
				},
			},
		},
	},
	{	version = "5.61",
		data = {
			{	name = "Changes",
				data = {
					{ header = "UI", body = "Fix tradeskill and additional button errors" },
				},
			},
		},
	},
	{	version = "5.60",
		data = {
			{	name = "Retail",
				data = {
					{ header = "Changes", body = "Preliminary support for Forever\nPlease report any issues" },
				},
			},
			{	name = "Forever",
				data = {
					{ header = "UI", body = "Blizzard Professions UI remains on screen\nSkillet option 'Hide Blizzard Frame' will scale it down\n'/skillet scaleframe <n>` to change scale from 0.1 to 1.0" },
				},
			},
		},
	},
	{	version = "5.59",
		data = {
			{	name = "Changes",
				data = {
					{ header = "UI", body = "Fix DA.DEBUG in .xml files" },
				},
			},
		},
	},
	{	version = "5.58",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Packaging", body = "Commit changes before releasing" },
				},
			},
		},
	},
	{	version = "5.57",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Update TOC for 120100" },
					{ header = "Misc", body = "Add secret protection to IsNotSupportedFollower" },
				},
			},
		},
	},
	{	version = "5.56",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Update TOC to 120007" },
					{ header = "Plugins", body = "Update Auctionator plugin" },
				},
			},
		},
	},
	{	version = "5.55",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Filters", body = "Add First Craft Bonus filter" },
					{ header = "Plugins", body = "Update CanIMogIt plugin" },
				},
			},
		},
	},
	{	version = "5.54",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Groups", body = "Fix RecipeGroupRenameEntry" },
					{ header = "TOC", body = "Update TOC to 120005" },
				},
			},
		},
	},
	{	version = "5.53",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Shopping", body = "Fix ignore on hand" },
				},
			},
		},
	},
	{	version = "5.52",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Crafting", body = "Add optional currency reagent" },
				},
			},
		},
	},
	{	version = "5.51",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Crafting", body = "Remove broken option" },
					{ header = "Options", body = "Add /skillet version" },
				},
			},
		},
	},
	{	version = "5.50",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Debug", body = "Add secret value tests to DA.TRACE" },
					{ header = "TSM", body = "(experimental) Add option to prefer the TradeSkillMaster UI" },
				},
			},
		},
	},
	{	version = "5.49",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Update TOC to 120001" },
				},
			},
		},
	},
	{	version = "5.48",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Crafting", body = "Remove code causing crafting failure" },
					{ header = "SkillLevels", body = "Update SkillLevels code and data" },
					{ header = "Reagents", body = "Fix deprecated GetCraftingReagentQualityChatIcon" },
					{ header = "Merchants", body = "Fix deprecated GetMerchantItemInfo" },
					{ header = "TOC", body = "Add 120000 to TOC" },
				},
			},
		},
	},
	{	version = "5.47",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Merchants", body = "Fix errors in MissingVendorItems" },
					{ header = "TOC", body = "Remove 120000 from TOC" },
				},
			},
		},
	},
	{	version = "5.46",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Add 110207, 120000 to TOC" },
				},
			},
		},
	},
	{	version = "5.45",
		data = {
			{	name = "Changes",
				data = {
					{ header = "UI", body = "Move Use Concentration button" },
				},
			},
		},
	},
	{	version = "5.44",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Packaging", body = "Remove LibDialog" },
					{ header = "TOC", body = "Add 110205 to TOC" },
					{ header = "Enchanting", body = "Allow counts > 1" },
				},
			},
		},
	},
	{	version = "5.43",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Update TOC to 110200" },
					{ header = "Skill Levels", body = "Update Skill Level data" },
					{ header = "Enchant Scrolls", body = "Update Enchant Scroll data" },
					{ header = "Inventory", body = "Update Player Bank structure" },
				},
			},
		},
	},
	{	version = "5.42",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Update TOC to 110107" },
					{ header = "Options", body = "Add sound and flash options to craft queue" },
					{ header = "Inventory", body = "Optimize bag handling" },
				},
			},
		},
	},
	{	version = "5.41",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Skill Levels", body = "Update Skill Level data and code" },
				},
			},
		},
	},
	{	version = "5.40",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Update TOC to 110105" },
				},
			},
		},
	},
	{	version = "5.39",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Add Category data" },
					{ header = "Skill Levels", body = "Update Skill Level data" },
				},
			},
		},
	},
	{	version = "5.38",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Plugins", body = "Add sell to vendor price and profit sorts to Auctionator" },
					{ header = "TOC", body = "Update TOC to 110100" },
				},
			},
		},
	},
	{	version = "5.37",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Update TOC to 110007" },
				},
			},
		},
	},
	{	version = "5.36",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Mod Keys", body = "Add '/skillet swapshiftkey' to change default shift behavior" },
				},
			},
		},
	},
	{	version = "5.35",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Update TOC to 110005" },
				},
			},
			{	name = "Fixes",
				data = {
					{ header = "Queuing", body = "Add more error checks" },
				},
			},
		},
	},
	{	version = "5.34",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Warband Bank", body = "Keep track of Warband (Account) bank" },
					{ header = "Wowhead URL", body = "Add to recipe right-click menu" },
					{ header = "Queuing", body = "Add more right-click queue to top" },
				},
			},
			{	name = "Fixes",
				data = {
					{ header = "EasyMenu", body = "Replace EasyMenu calls" },
					{ header = "Sorting", body = "Add more error checks" },
					{ header = "Plugins", body = "Auctionator error checks" },
					{ header = "Tooltips", body = "Use GameTooltip instead of SkilletTradeskillTooltip" },
					{ header = "Localization", body = "Add localization to some error strings" },
				},
			},
		},
	},
	{	version = "5.33",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Skill Levels", body = "Separate skill level data into two files" },
				},
			},
			{	name = "Fixes",
				data = {
					{ header = "Shopping List", body = "Fix issue #98, items outside of frame" },
				},
			},
		},
	},
	{	version = "5.32",
		data = {
			{	name = "Fixes",
				data = {
					{ header = "All", body = "Fix GetSpellInfo calls" },
				},
			},
		},
	},
	{	version = "5.31",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Update TOC to 110002" },
				},
			},
			{	name = "Fixes",
				data = {
					{ header = "Inventory", body = "Add Warband Bank" },
					{ header = "TradeSkills", body = "Fix TradeSkill buttons" },
				},
			},
		},
	},
	{	version = "5.30",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Update TOC to 110000" },
				},
			},
			{	name = "Fixes",
				data = {
					{ header = "ShowOptions", body = "Fix ShowOptions()" },
					{ header = "Display required level", body = "Fix width when Grouping is 'Flat'" },
				},
			},
		},
	},
	{	version = "5.28",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Update TOC to 100207" },
					{ header = "TOC", body = "Sync SkillLevelData with Skillet-Classic" },
				},
			},
		},
	},
	{	version = "5.27",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Update TOC to 100206" },
				},
			},
		},
	},
	{	version = "5.26",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Update TOC to 100205" },
				},
			},
		},
	},
	{	version = "5.25",
		data = {
			{	name = "Fixes",
				data = {
					{ header = "Issues", body = "Fix attempt to perform arithmetic on local 'have' (a nil value)" },
				},
			},
		},
	},
	{	version = "5.24",
		data = {
			{	name = "New Features",
				data = {
					{ header = "Queuing", body = "Ignore queued reagents. Queuing recipes which share reagents will queue all of them" },
					{ header = "Shopping", body = "Ignore items on hand. The shopping list will reflect everything needed to process the queue" },
				},
			},
		},
	},
	{	version = "5.23",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Update TOC to 100200" },
				},
			},
		},
	},
	{	version = "5.22",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Update TOC to 100107" },
				},
			},
		},
	},
	{	version = "5.21",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Update TOC to 100105" },
				},
			},
		},
	},
	{	version = "5.20",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Clean up", body = "Move db.char to db.profile" },
					{ header = "Reagents", body = "Add more reagent slots" },
					{ header = "Required Reagents", body = "Add required reagents (optionals with required=true)" },
				},
			},
		},
	},
	{	version = "5.19",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Auctionator", body = "Fix plugin quality issues\nMove the Auctionator button" },
					{ header = "Queuing", body = "Add one at a time option\n    false = Queue items with modified reagents all at once\n    true  = Queue items with modified reagents one by one" },
				},
			},
		},
	},
	{	version = "5.18",
		data = {
			{	name = "Changes",
				data = {
					{ header = "Cleanup", body = "Code Cleanup" },
				},
			},
		},
	},
	{	version = "5.17",
		data = {
			{	name = "Fixes",
				data = {
					{ header = "Issues", body = "Fix scrolling" },
				},
			},
		},
	},
	{	version = "5.16",
		data = {
			{	name = "Changes",
				data = {
					{ header = "TOC", body = "Add addon icon" },
				},
			},
		},
	},
	{	version = "5.14",
		data = {
			{	name = "Fixes",
				data = {
					{ header = "TOC", body = "Update TOC to 100100" },
				},
			},
			{	name = "New Features",
				data = {
					{ header = "Table", body = "Add customPrice table" },
					{ header = "Commands", body = "Add \"/skillet customadd\", \"/skillet customdel\", \"/skillet customshow\", \"/skillet customclear\"," },
					{ header = "Plugins", body = "Auctionator refactor code and use customPrice table for costs" },
				},
			},
		},
	},
	{	version = "5.13",
		data = {
			{	name = "Fixes",
				data = {
					{ header = "Issues", body = "Fix #86, Blizzard Frame is invisible" },
				},
			},
		},
	},
	{	version = "5.10",
		data = {
			{	name = "New Features",
				data = {
					{ header = "Filter", body = "Add an option to display learned and unlearned recipes at the same time. Unlearned recipes will be prefixed with a '-' sign"},
					{ header = "Queue", body = "Add right-click on the \"Queue\" button to queue to the front" },
				},
			},
		},
	},
	{	version = "5.09",
		data = {
			{	name = "New Features",
				data = {
					{ header = "News", body = "Add News with options to display Always, Once (each version change) per Account, Once (each version change) per Player, and Never" },
					{ header = "Commands", body = "Add \"/skillet news\" to open (or close) the news frame" },
				},
			},
			{	name = "Changes",
				data = {
					{ header = "Queuing", body = "Better queuing of modified craftable reagents" },
					{ header = "Tooltips", body = "Add tooltip to unselected salvage, optional, and finishing reagents" },
				},
			},
		},
	},
	{	version = "5.08",
		data = {
			{	name = "Fixes",
				data = {
					{ header = "Issues", body = "Fix #84, fetch modified reagents from banks" },
				},
			},
		},
	},
	{	version = "5.07",
		data = {
			{	name = "Fixes",
				data = {
					{ header = "Issues", body = "Fix #84, reorder local ShoppingList functions" },
				},
			},
		},
	},
	{	version = "5.06",
		data = {
			{	name = "Fixes",
				data = {
					{ header = "Titlebar", body = "Fix gradient" },
					{ header = "Shoppinglist", body = "Fix sort error" },
				},
			},
			{	name = "Changes",
				data = {
					{ header = "Wago", body = "Add X-Wago-ID" },
					{ header = "Debug", body = "Add second level trace function" },
					{ header = "Plugins", body = "Add ProcessQueue plugin hook" },
					{ header = "Events", body = "Move bag events to ShoppingList.lua" },
				},
			},
		},
	},
	{	version = "5.05",
		data = {
			{	name = "Fixes",
				data = {
					{ header = "Titlebar", body = "Restore gradient" },
				},
			},
			{	name = "Changes",
				data = {
					{ header = "Right-Click", body = "Move Salvage, Modified, Optional, and Finishing list opening to Right-Click (or Alt-Click)" },
					{ header = "Shift-Click", body = "Add links to Modified reagents" },
					{ header = "Left-Click", body = "Add open modified craftable reagents" },
					{ header = "Plugins", body = "Add ProcessQueue plugin hook" },
					{ header = "Events", body = "Move bag events to ShoppingList.lua" },
				},
			},
		},
	},
}