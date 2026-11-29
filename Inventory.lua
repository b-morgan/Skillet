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
local PT = LibStub("LibPeriodicTable-3.1")

--
-- reagent craftability check
-- not considering alts
-- does consider queued recipes
--
-- Note: this function is recursive
--
function Skillet:InventoryReagentCraftability(reagentID, level)
	if level == nil then level = 1 end
	if not reagentID or type(reagentID) == "table" or reagentID == 0 then
		--DA.DEBUG(1,"InventoryReagentCraftability("..tostring(reagentID)..", "..tostring(level)..")")
		return 0, 0, 0
	end
	--DA.DEBUG(1,"InventoryReagentCraftability("..tostring(reagentID)..", "..tostring(level)..") -- "..tostring((C_Item.GetItemInfo(reagentID))))
	local player = Skillet.currentPlayer
	if not self.db.realm.inventoryData then
		self.db.realm.inventoryData = {}
	end
	if player and not self.db.realm.inventoryData[player] then
		self.db.realm.inventoryData[player] = {}
	end
	if self.visited[reagentID] then
		local reagentA, reagentB, reagentC, reagentCV = self:GetInventory(player, reagentID)
		return reagentC, reagentCV, reagentB
	end
	self.visited[reagentID] = true
	local numReagentsCrafted = 0
	local numReagentsCraftedVendor = 0
	local numReagentsCraftedBank = 0
	local skillIndexLookup = self.data.skillIndexLookup
	local recipeSource = self.db.global.itemRecipeSource[reagentID]
	if recipeSource then
		--DA.DEBUG(2,"     ReagentCraftability: reagentID= "..tostring(reagentID).."("..tostring((C_Item.GetItemInfo(reagentID))).."), recipeSource= "..DA.DUMP1(recipeSource))
		for childRecipeID in pairs(recipeSource) do
			local childRecipe = self:GetRecipe(childRecipeID)
			local childSkillIndex = skillIndexLookup[childRecipeID]
			if childSkillIndex and childRecipe and #childRecipe.reagentData > 0 and
			  not self.TradeSkillIgnoredMats[childRecipeID] and not self.db.realm.userIgnoredMats[player][childRecipeID] then
				local numCraftable = 100000
				local numCraftableVendor = 100000
				local numCraftableBank = 100000
				for i=1,#childRecipe.reagentData,1 do
					local childReagent = childRecipe.reagentData[i]
					local numReagentOnHand, numReagentPlusBank
					if Skillet.isRetail then
						numReagentOnHand = C_Item.GetItemCount(childReagent.reagentID,true,false,true,true)
						numReagentPlusBank = 0
					else
						numReagentOnHand = C_Item.GetItemCount(childReagent.reagentID,false) -- Forever can only craft from bags
						numReagentPlusBank = C_Item.GetItemCount(childReagent.reagentID,true)
					end
					local numReagentCraftable, numReagentCraftableVendor, numReagentCraftableBank = self:InventoryReagentCraftability(childReagent.reagentID, level + 1)
					numReagentCraftable = numReagentCraftable + numReagentOnHand
					numReagentCraftableVendor = numReagentCraftableVendor + numReagentOnHand
					numReagentCraftableBank = numReagentCraftableBank + numReagentPlusBank -- numReagentOnHand -- may need to subtract on hand
					numCraftable = math.min(numCraftable, math.floor(numReagentCraftable/childReagent.numNeeded))
					if not self:VendorSellsReagent(childReagent.reagentID) then
						numCraftableVendor = math.min(numCraftableVendor, math.floor(numReagentCraftableVendor/childReagent.numNeeded))
					else
						--DA.DEBUG(2,"     ReagentCraftability: VendorSellsReagent")
					end
				end
				numReagentsCrafted = numReagentsCrafted + numCraftable * childRecipe.numMade
				numReagentsCraftedVendor = numReagentsCraftedVendor + numCraftableVendor * childRecipe.numMade
				numReagentsCraftedBank = numReagentsCraftedBank + numCraftableBank * childRecipe.numMade
			end
		end
	else
		--DA.DEBUG(2,"     ReagentCraftability: reagentID= "..tostring(reagentID).."("..tostring((C_Item.GetItemInfo(reagentID))).."), recipeSource= nil")
	end
	local queued = 0
	if self.db.realm.reagentsInQueue[player] then
		queued = self.db.realm.reagentsInQueue[player][reagentID] or 0
	end
	local numInBags, numInBoth = self:GetInventory(player, reagentID)
	local numCrafted = numReagentsCrafted + queued
	local numCraftedVendor = numReagentsCraftedVendor + queued
	local numCraftedBank = numReagentsCraftedBank + queued
	if numCraftedVendor == 0 then
		self.db.realm.inventoryData[player][reagentID] = numInBags.." "..numInBoth
	else
		self.db.realm.inventoryData[player][reagentID] = numInBags.." "..numInBoth.." "..numCrafted.." "..numCraftedVendor
	end
	--DA.DEBUG(1,"InventoryReagentCraftability: numCrafted= "..tostring(numCrafted)..", numCraftedVendor= "..tostring(numCraftedVendor)..", numCraftedBank= "..tostring(numCraftedBank))
	return numCrafted or 0, numCraftedVendor or 0, numCraftedBank or 0
end

--
-- recipe iteration check: calculate how many times a recipe can be iterated with materials available
-- (not to be confused with the reagent craftability which is designed to determine how many
-- craftable reagents are available for recipe iterations)
--
function Skillet:InventorySkillIterations(tradeID, recipe)
	--DA.DEBUG(1,"InventorySkillIterations("..tostring(tradeID)..", "..tostring(recipe.name)..")")
	local player = Skillet.currentPlayer
	local faction = self.db.realm.faction[player]
	if recipe then	-- make sure that recipe is in the database before continuing
		local recipeID = recipe.spellID
		local numMade = recipe.numMade
		local numCraft = 100000
		local numCraftable = 100000
		local numCraftVendor = 100000
		local numCraftableVendor = 100000
		local numCraftAlts = 100000
		local numCraftBank = 100000
		local numCraftableBank = 100000
		local vendorOnly = true
		local reagents = {}
		for i=1,#recipe.reagentData do
			if recipe.reagentData[i].reagentID then
				table.insert(reagents, {reagentID = recipe.reagentData[i].reagentID, numNeeded = recipe.reagentData[i].numNeeded })
			end
		end
		if recipe.modifiedData then
			for i=1,#recipe.modifiedData do
				if recipe.modifiedData[i].reagentID then
--					table.insert(reagents, {reagentID = recipe.modifiedData[i].reagentID, numNeeded = recipe.modifiedData[i].numNeeded })
					table.insert(reagents, {reagentID = recipe.modifiedData[i].schematic.reagents, numNeeded = recipe.modifiedData[i].numNeeded })
				end
			end
		end
		for _,reagent in pairs(reagents) do
			local reagentID = reagent.reagentID
			local numNeeded = reagent.numNeeded
			local reagentBags = 0
			local reagentAvailable = 0
			local reagentCraftable = 0
			local reagentCraftableVendor = 0
			local reagentCraftableBank = 0
			local reagentAvailableAlts = 0
			reagentBags, reagentAvailable, reagentCraftable, reagentCraftableVendor = self:GetInventory(player, reagentID)
--			if Skillet.isForever then
--				reagentAvailable = reagentBags
--			end
			if reagentCraftable == 0 then
				reagentCraftable, reagentCraftableVendor, reagentCraftableBank = self:InventoryReagentCraftability(reagentID)
			end
			for alt in pairs(self.db.realm.inventoryData) do
				if alt ~= player and self.db.realm.faction[alt] == faction then
					local altBags, altBoth = self:GetInventory(alt, reagentID)
					reagentAvailableAlts = reagentAvailableAlts + altBoth
				end
			end
			if Skillet.db.profile.use_guildbank_as_alt then
				local guildName = GetGuildInfo("player")
				local cachedGuildbank = Skillet.db.global.cachedGuildbank
				if guildName and cachedGuildbank[guildName] then
					if type(reagentID) ~= "table" then
						reagentAvailableAlts = reagentAvailableAlts + (cachedGuildbank[guildName][reagentID] or 0)
					elseif type(reagentID) == "table" then
						for i=1,#reagentID do
							reagentAvailableAlts = reagentAvailableAlts + (cachedGuildbank[guildName][reagentID[i].itemID] or 0)
						end
					end
				end
			end
			if type(reagentID) ~= "table" and self:VendorSellsReagent(reagentID) then	-- if it's available from a vendor, then only worry about bag inventory
				local vendorAvailable, vendorAvailableAlts = Skillet:VendorItemAvailable(reagentID)
				if Skillet.isForever then
					numCraft = math.min(numCraft, math.floor(reagentBags/numNeeded))
					numCraftable = math.min(numCraftable, math.floor((reagentBags+reagentCraftable)/numNeeded))
				else
					numCraft = math.min(numCraft, math.floor(reagentAvailable/numNeeded))
					numCraftable = math.min(numCraftable, math.floor((reagentAvailable+reagentCraftable)/numNeeded))
				end
				numCraftVendor = math.min(numCraftVendor, math.floor(vendorAvailable/numNeeded))
				numCraftAlts = math.min(numCraftAlts, math.floor(vendorAvailableAlts/numNeeded))
				numCraftBank = math.min(numCraftBank, math.floor(reagentAvailable/numNeeded))
				numCraftableBank = math.min(numCraftableBank, math.floor((reagentAvailable+reagentCraftable)/numNeeded))
			else
				vendorOnly = false
				if Skillet.isForever then
					numCraft = math.min(numCraft, math.floor(reagentBags/numNeeded))
					numCraftable = math.min(numCraftable, math.floor((reagentBags+reagentCraftable)/numNeeded))
				else
					numCraft = math.min(numCraft, math.floor(reagentAvailable/numNeeded))
					numCraftable = math.min(numCraftable, math.floor((reagentAvailable+reagentCraftable)/numNeeded))
				end
				numCraftableVendor = math.min(numCraftableVendor, math.floor((reagentAvailable+reagentCraftableVendor)/numNeeded))
				numCraftVendor = math.min(numCraftVendor, numCraftableVendor)
				numCraftAlts = math.min(numCraftAlts, math.floor(reagentAvailableAlts/numNeeded))
				numCraftBank = math.min(numCraftBank, math.floor(reagentAvailable/numNeeded))
				numCraftableBank = math.min(numCraftableBank, math.floor((reagentAvailable+reagentCraftable)/numNeeded))
			end
		end --for
		recipe.vendorOnly = vendorOnly
		if numCraft == numCraftable then
			numCraftable = 0					-- only keep craftable count if different
		end
		if numCraftable == numCraftVendor or numCraftBank == numCraftVendor then
			numCraftVendor = 0					-- only keep vendor count if different
		end
		if numCraftable == numCraftBank then
			numCraftBank = 0					-- only keep bank count if different
		end
		--DA.DEBUG(1,"     SkillIterations: recipeID= "..tostring(recipeID).."("..tostring(recipe.name)..") numCraft= "..tostring(numCraft)..", numCraftable= "..tostring(numCraftable)..", numCraftVendor= "..tostring(numCraftVendor)..", numCraftAlts= "..tostring(numCraftAlts)..", numCraftBank= "..tostring(numCraftBank))
		return numCraft * numMade, numCraftable * numMade, numCraftVendor * numMade, numCraftAlts * numMade, numCraftBank * numMade
	else
		--DA.DEBUG(1,"     SkillIterations: recipeID= "..tostring(recipeID).."("..tostring(recipe.name)..") has no reagent data")
	end
	return 0, 0, 0, 0, 0
end

function Skillet:InventoryScan()
	--DA.DEBUG(0,"InventoryScan()")
	local player = self.currentPlayer
	if self.linkedSkill or self.isGuild or player ~= Skillet:unitName("player") then
		return
	end
	local cachedInventory = self.db.realm.inventoryData[player]
	if not cachedInventory then
		cachedInventory = {}
	end
	local inventoryLocal = {}
	local reagent
	local numInBags
	local numInBoth
	if self.db.global.itemRecipeUsedIn then
		for reagentID in pairs(self.db.global.itemRecipeUsedIn) do
			--DA.DEBUG(2,"reagent "..tostring(C_Item.GetItemInfo(reagentID)).." "..tostring(inventoryLocal[reagentID]))
			if reagentID and not inventoryLocal[reagentID] then			-- have we calculated this one yet?
				--DA.DEBUG(2,"Using API")
				numInBags = C_Item.GetItemCount(reagentID,false)				-- bags
				numInBoth = C_Item.GetItemCount(reagentID,true,false,true,true)	-- both bank and bags
				inventoryLocal[reagentID] = tostring(numInBags).." "..tostring(numInBoth) -- only what we have for now (no craftability info)
				--DA.DEBUG(2,"inventoryLocal["..reagentID.."]="..inventoryLocal[reagentID])
			end
		end
	end
	self.visited = {} -- this is a simple infinite loop avoidance scheme: basically, don't visit the same node twice
	if inventoryLocal then
--
-- now calculate the craftability of these same reagents
--
		for reagentID,inventory in pairs(inventoryLocal) do
			local numCrafted, numCraftedVendor, numCraftedBank = self:InventoryReagentCraftability(reagentID)
			if numCraftedVendor > 0 then
				inventoryLocal[reagentID] = tostring(inventoryLocal[reagentID]).." "..tostring(numCrafted).." "..tostring(numCraftedVendor)
			end
		end
--
-- remove any reagents that don't show up in our inventory
--
		for reagentID,inventory in pairs(inventoryLocal) do
			if inventoryLocal[reagentID] == 0 or inventoryLocal[reagentID] == "0" or inventoryLocal[reagentID] == "0 0" or
			  inventoryLocal[reagentID] == "0 0 0" or inventoryLocal[reagentID] == "0 0 0 0" or inventoryLocal[reagentID] == "0 0 0 0 0" then
				inventoryLocal[reagentID] = nil
				cachedInventory[reagentID] = nil
			else
				cachedInventory[reagentID] = inventoryLocal[reagentID]
			end
		end
	end
	--DA.DEBUG(0,"InventoryScan: return")
end

function Skillet:GetInventory(player, reagentID)
	--DA.DEBUG(0,"GetInventory("..tostring(player)..", "..tostring(reagentID)..")")
	if player and reagentID then
		local bags = 0
		local both = 0
		local make = 0
		local wven = 0
		local found = false
		if self.db.realm.inventoryData[player] then
			if type(reagentID) ~= "table" then
				if self.db.realm.inventoryData[player][reagentID] then
					found = true
					--DA.DEBUG(1,"GetInventory: reagentID= "..tostring(reagentID)..", inventoryData= "..tostring(self.db.realm.inventoryData[player][reagentID]))
					bags, both, make, wven = string.split(" ", self.db.realm.inventoryData[player][reagentID])
				end
			else
				--DA.DEBUG(2,"GetInventory(I): #reagentID= "..tostring(#reagentID)..", reagentID= "..DA.DUMP1(reagentID))
				for i = 1, #reagentID do
					if self.db.realm.inventoryData[player][reagentID[i].itemID] then
						found = true
						--DA.DEBUG(2,"GetInventory: itemID= "..tostring(reagentID[i].itemID)..", inventoryData= "..tostring(self.db.realm.inventoryData[player][reagentID[i].itemID]))
						local b, h, m, v = string.split(" ", self.db.realm.inventoryData[player][reagentID[i].itemID])
						bags = bags + (tonumber(b) or 0)
						both = both + (tonumber(h) or 0)
						make = make + (tonumber(m) or 0)
						wven = wven + (tonumber(v) or 0)
					end
				end
			end
			if found then
				return tonumber(bags) or 0, tonumber(both) or 0, tonumber(make) or 0, tonumber(wven) or 0
			end
		end
		if player == self.currentPlayer then
			if type(reagentID) ~= "table" then
				bags = C_Item.GetItemCount(reagentID,false) or 0
				both = C_Item.GetItemCount(reagentID,true,false,true,true) or 0
			else
				--DA.DEBUG(2,"GetInventory(C): #reagentID= "..tostring(#reagentID)..", reagentID= "..DA.DUMP1(reagentID))
				for i = 1, #reagentID do
					--DA.DEBUG(2,"GetInventory: itemID= "..tostring(reagentID[i].itemID))
					bags = bags + (C_Item.GetItemCount(reagentID[i].itemID,false) or 0)
					both = both + (C_Item.GetItemCount(reagentID[i].itemID,true,false,true,true) or 0)
				end
			end
			return bags, both, 0, 0
		end
	end
	return 0, 0, 0, 0		-- bags, both, make, make with vendor
end

--
-- queries for vendor info for a particular itemID
--
function Skillet:VendorSellsReagent(itemID)
	--DA.DEBUG(0,"VendorSellsReagent("..tostring(itemID)..")")
	if self.db.global.MissingVendorItems[itemID] then
		if type(self.db.global.MissingVendorItems[itemID]) == 'table' then
			if Skillet.db.profile.use_altcurrency_vendor_items then
				--DA.DEBUG(1,"VendorSellsReagent: "..tostring(itemID).." (altcurrency)")
				return true
			else
				--DA.DEBUG(1,"VendorSellsReagent: "..tostring(itemID).." (table)")
				return true
			end
		else
			--DA.DEBUG(1,"VendorSellsReagent: "..tostring(itemID))
			return true
		end
	end
--
-- Check the LibPeriodicTable data next
--
	if PT and itemID~=0 and not Skillet.db.global.NotVendorItems[itemID] then
		if PT:ItemInSet(itemID,"Tradeskill.Mat.BySource.Vendor") then
			--DA.DEBUG(1,"VendorSellsReagent: "..tostring(itemID))
			return true
		end
	end
	return false
end

--
-- returns the number of items that can be bought limited by the amount of currency available
--
function Skillet:VendorItemAvailable(itemID)
	--DA.DEBUG(0,"VendorItemAvailable("..tostring(itemID)..")")
	local _, divider, currency
	local currencyAvailable = 0
	local currencyAvailableAlts = 0
	if self.SpecialVendorItems[itemID] then
		divider = self.SpecialVendorItems[itemID][1]
		currency = self.SpecialVendorItems[itemID][2]
		currencyAvailable = self:GetInventory(self.currentPlayer, currency)
		for alt in pairs(self.db.realm.inventoryData) do
			if alt ~= self.currentPlayer then
				local altBoth = self:GetInventory(alt, currency)
				currencyAvailableAlts = currencyAvailableAlts + (altBoth or 0)
			end
		end
		return math.floor(currencyAvailable / divider), math.floor(currencyAvailableAlts / divider)
	elseif self.db.global.MissingVendorItems[itemID] then
		local MissingVendorItem = self.db.global.MissingVendorItems[itemID]
		if type(MissingVendorItem) == 'table' then	-- table entries are {name, quantity, currencyName, currencyID, currencyCount}
			if Skillet.db.profile.use_altcurrency_vendor_items then
				--DA.DEBUG(1,"MissingVendorItem="..DA.DUMP1(MissingVendorItem))
				if MissingVendorItem[4] and MissingVendorItem[4] > 0 then
					currencyAvailable = self:GetInventory(self.currentPlayer, MissingVendorItem[4])
				elseif MissingVendorItem[4] then
					local cinfo = C_CurrencyInfo.GetCurrencyInfo(-1 * MissingVendorItem[4])
					if cinfo then
						--DA.DEBUG(1,"cinfo="..DA.DUMP1(cinfo))
						currencyAvailable = cinfo.quantity
					end
				else
					return 0, 0		-- vendor sells item for an alternate currency and we are ignoring it.
				end
				--DA.DEBUG(1,"currencyAvailable="..tostring(currencyAvailable))
--
-- compute how many this player can buy with alternate currency and return 0 for alts
--
				return math.floor(MissingVendorItem[2] * currencyAvailable / (MissingVendorItem[5] or 1)), 0
			else
				return 0, 0		-- vendor sells item for an alternate currency and we are ignoring it.
			end
		else
			return 100000, 100000	-- vendor sells item for gold, price is not available so assume lots of gold
		end
	else
		return 100000, 100000	-- vendor sells item for gold, price is not available so assume lots of gold
	end
end
