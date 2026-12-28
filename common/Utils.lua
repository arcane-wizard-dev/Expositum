local addonName, EXT = ...

if EXT.State and EXT.State.libraryIncompatible then return end

-- Library
local AWL = ArcaneWizardLibrary
local Addon = AWL:GetAddon(addonName)

-- Localization
local L = EXT.Localization

-- Current module
local Utils = EXT.Modules.Utils

-----------------------
--- Local Functions ---
-----------------------

local function PrintChatMessage(color, prefix, msg)
	DEFAULT_CHAT_FRAME:AddMessage(color:WrapTextInColorCode(prefix .. ": ") .. tostring(msg))
end

------------------------
--- Module Functions ---
------------------------

function Utils:PrintMessage(msg)
	PrintChatMessage(NORMAL_FONT_COLOR, addonName, msg)
end

function Utils:PrintDebug(msg, ...)
	if not EXT.Settings.general["debug-mode"] then return end

	Addon:PrintDebug(msg, ...)
end

function Utils:PrintDebugAdvanced(msg, ...)
	if not EXT.Settings.general["debug-mode"] or EXT.Settings.general["debug-level"] ~= "advanced" then return end

	Addon:PrintDebug(msg, ...)
end

function Utils.OpenHelp()
	AWL.Frames:OpenSlashHelp(addonName, {SLASH_Expositum1, SLASH_Expositum2}, {
		{name = "log"},
		{name = "version"},
		{name = "profile"}
	}, {
		{id = "EXT-001", question = L["help.faq.stack-size.question"], answer = L["help.faq.stack-size.answer"]},
		{
			id = "EXT-002",
			question = L["help.faq.expansion.question"],
			answer = L["help.faq.expansion.answer"],
			available = AWL.GAME_TYPE_RETAIL
		},
		{id = "EXT-003", question = L["help.faq.missing-details.question"], answer = L["help.faq.missing-details.answer"]},
		{id = "EXT-004", question = L["help.faq.item-id.question"], answer = L["help.faq.item-id.answer"]},
		{id = "EXT-005", question = L["help.faq.layout.question"], answer = L["help.faq.layout.answer"]}
	})
end

function Utils:OpenSettings()
	if not Addon:OpenCategory() then
		self:PrintDebug("In combat. The options menu cannot be opened.")

		return false
	end

	return true
end

function Utils:InitializeDatabase()
	local dbInit = Addon:InitializeOptions({
		databaseName = "Expositum_Options_v4",
		defaults = EXT.OPTIONS_DEFAULTS,
		onOpenSettings = function()
			return self:OpenSettings()
		end
	})

	if not dbInit then
		return nil
	end

	EXT.Settings.global = dbInit.global
	EXT.Settings.general = dbInit.settings["general"]
	EXT.Settings.tooltip = dbInit.settings["tooltip"]

	return dbInit
end

function Utils:InitializeMinimapButton()
	self.minimapButton = Addon:RegisterMinimapButton({
		db = EXT.Settings.general["minimap-button"],
		tooltip = L["minimap-button.tooltip"]
	})
end
