local addonName, EXT = ...

if EXT.State and EXT.State.libraryIncompatible then return end

-- Library
local AWL = ArcaneWizardLibrary
local Addon = AWL:GetAddon(addonName)

-- Localization
local L = EXT.Localization

-- Current module
local Options = EXT.Modules.Options

-- Module imports
local TooltipConfig = EXT.UIConfig.Tooltip
local Utils = EXT.Modules.Utils

-- Variables
local minimapButtonProxy = setmetatable({}, {
	__index = function(_, key)
		if key == "hide" then
			return not EXT.Settings.general["minimap-button"]["hide"]
		end
	end,
	__newindex = function(_, key, value)
		if key ~= "hide" then
			return
		end

		EXT.Settings.general["minimap-button"]["hide"] = not value

		if value then
			Utils.minimapButton:Show(addonName)
		else
			Utils.minimapButton:Hide(addonName)
		end
	end,
})

------------------------
--- Module Functions ---
------------------------

function Options:Initialize()
	local category, layout = AWL.Settings:CreateCategory(addonName)

	layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(L["options.general"]))

	-- Minimap Button
	AWL.Settings:AddCheckbox(category, {
		variableTable	= minimapButtonProxy,
		settingKey		= addonName .. "_hide",
		variableName	= "hide",
		name			= L["options.general.minimap-button.name"],
		tooltip			= L["options.general.minimap-button.tooltip"],
		default			= not EXT.OPTIONS_DEFAULTS.general["minimap-button"].hide
	})

	-- Debug Mode
	AWL.Settings:AddCheckboxDropdownCombo(category, layout, {
		variableTable			= EXT.Settings.general,
		checkboxSettingKey		= addonName .. "_debug-mode",
		checkboxVariableName	= "debug-mode",
		checkboxName			= L["options.general.debug-mode.name"],
		checkboxTooltip			= L["options.general.debug-mode.tooltip"],
		checkboxDefault			= EXT.OPTIONS_DEFAULTS.general["debug-mode"],
		dropdownSettingKey		= addonName .. "_debug-level",
		dropdownVariableName	= "debug-level",
		dropdownName			= L["options.general.debug-mode.level.name"],
		dropdownTooltip			= L["options.general.debug-mode.level.tooltip"],
		dropdownDefault			= EXT.OPTIONS_DEFAULTS.general["debug-level"],
		dropdownOptions			= {
			{value = "basic", label = L["options.general.debug-mode.level.value.basic"]},
			{value = "advanced", label = L["options.general.debug-mode.level.value.advanced"]}
		}
	})

	-- Debug History
	AWL.Settings:AddDebugHistoryButton(layout, addonName)

	layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(L["options.tooltip"]))
	local _, isDisplayExpanded = AWL.Settings:AddExpandableHeader(layout, L["options.tooltip.section.display"])

	-- Layout
	AWL.Settings:AddDropdown(category, {
		variableTable	= EXT.Settings.tooltip,
		settingKey		= addonName .. "_layout",
		variableName	= "layout",
		name			= L["options.tooltip.layout.name"],
		tooltip			= L["options.tooltip.layout.tooltip"],
		default			= EXT.OPTIONS_DEFAULTS["tooltip"]["layout"],
		options			= TooltipConfig.layoutOptions,
		shownPredicate	= isDisplayExpanded
	})

	-- Blank Line Position
	AWL.Settings:AddDropdown(category, {
		variableTable	= EXT.Settings.tooltip,
		settingKey		= addonName .. "_blank-line-position",
		variableName	= "blank-line-position",
		name			= L["options.tooltip.blank-line-position.name"],
		tooltip			= L["options.tooltip.blank-line-position.tooltip"],
		default			= EXT.OPTIONS_DEFAULTS["tooltip"]["blank-line-position"],
		options			= TooltipConfig.blankLinePositionOptions,
		shownPredicate	= isDisplayExpanded
	})

	local _, isItemInfoExpanded = AWL.Settings:AddExpandableHeader(layout, L["options.tooltip.section.item-info"])

	-- Expansion Check
	if AWL.GAME_TYPE_RETAIL then
		local expansionInitializer, expansionSetting = AWL.Settings:AddCheckbox(category, {
			variableTable	= EXT.Settings.tooltip,
			settingKey		= addonName .. "_expansion",
			variableName	= "expansion",
			name			= L["options.tooltip.expansion.name"],
			tooltip			= L["options.tooltip.expansion.tooltip"],
			default			= EXT.OPTIONS_DEFAULTS["tooltip"]["expansion"],
			shownPredicate	= isItemInfoExpanded
		})

		-- Expansion Display
		AWL.Settings:AddDropdown(category, {
			variableTable	= EXT.Settings.tooltip,
			settingKey		= addonName .. "_expansion-display",
			variableName	= "expansion-display",
			name			= L["options.tooltip.expansion-display.name"],
			tooltip			= L["options.tooltip.expansion-display.tooltip"],
			default			= EXT.OPTIONS_DEFAULTS["tooltip"]["expansion-display"],
			options			= TooltipConfig.expansionDisplayOptions,
			parentInit		= expansionInitializer,
			parentCondition	= function() return expansionSetting:GetValue() end,
			shownPredicate	= isItemInfoExpanded
		})
	end

	-- Category
	AWL.Settings:AddCheckbox(category, {
		variableTable	= EXT.Settings.tooltip,
		settingKey		= addonName .. "_category",
		variableName	= "category",
		name			= L["options.tooltip.category.name"],
		tooltip			= L["options.tooltip.category.tooltip"],
		default			= EXT.OPTIONS_DEFAULTS["tooltip"]["category"],
		shownPredicate	= isItemInfoExpanded
	})

	-- Rarity
	AWL.Settings:AddCheckbox(category, {
		variableTable	= EXT.Settings.tooltip,
		settingKey		= addonName .. "_rarity",
		variableName	= "rarity",
		name			= L["options.tooltip.rarity.name"],
		tooltip			= L["options.tooltip.rarity.tooltip"],
		default			= EXT.OPTIONS_DEFAULTS["tooltip"]["rarity"],
		shownPredicate	= isItemInfoExpanded
	})

	-- Item Level
	AWL.Settings:AddCheckbox(category, {
		variableTable	= EXT.Settings.tooltip,
		settingKey		= addonName .. "_item-level",
		variableName	= "item-level",
		name			= L["options.tooltip.item-level.name"],
		tooltip			= L["options.tooltip.item-level.tooltip"],
		default			= EXT.OPTIONS_DEFAULTS["tooltip"]["item-level"],
		shownPredicate	= isItemInfoExpanded
	})

	-- Item ID
	AWL.Settings:AddCheckbox(category, {
		variableTable	= EXT.Settings.tooltip,
		settingKey		= addonName .. "_item-id",
		variableName	= "item-id",
		name			= L["options.tooltip.item-id.name"],
		tooltip			= L["options.tooltip.item-id.tooltip"],
		default			= EXT.OPTIONS_DEFAULTS["tooltip"]["item-id"],
		shownPredicate	= isItemInfoExpanded
	})

	-- Maximum Stack Size
	local stackInitializer, stackSetting = AWL.Settings:AddCheckbox(category, {
		variableTable	= EXT.Settings.tooltip,
		settingKey		= addonName .. "_max-stack-size",
		variableName	= "max-stack-size",
		name			= L["options.tooltip.max-stack-size.name"],
		tooltip			= L["options.tooltip.max-stack-size.tooltip"],
		default			= EXT.OPTIONS_DEFAULTS["tooltip"]["max-stack-size"],
		shownPredicate	= isItemInfoExpanded
	})

	-- Hide Non-stackable Items
	AWL.Settings:AddCheckbox(category, {
		variableTable	= EXT.Settings.tooltip,
		settingKey		= addonName .. "_hide-single-stack",
		variableName	= "hide-single-stack",
		name			= L["options.tooltip.hide-single-stack.name"],
		tooltip			= L["options.tooltip.hide-single-stack.tooltip"],
		default			= EXT.OPTIONS_DEFAULTS["tooltip"]["hide-single-stack"],
		parentInit		= stackInitializer,
		parentCondition	= function() return stackSetting:GetValue() end,
		shownPredicate	= isItemInfoExpanded
	})

	-- Profiles Section
	AWL.Settings:AddProfilesSection(layout, {
		useAccountProfile			= Addon:IsAccountProfile(),
		onSwitchProfile				= function()
			Addon:ToggleProfileMode()
			ReloadUI()
		end,
		onDeleteCharacterProfiles	= function()
			Addon:ResetAllCharacterProfiles()
			ReloadUI()
		end
	})

	-- About Section
	AWL.Settings:AddAboutSection(layout, addonName, EXT.CHANGELOG, Utils.OpenHelp)

	Settings.RegisterAddOnCategory(category)

	Addon:SetMainCategoryId(category:GetID())
end
