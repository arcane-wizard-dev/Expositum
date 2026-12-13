local _, EXT = ...

if EXT.State and EXT.State.libraryIncompatible then return end

EXT.Localization = setmetatable({}, {
	__index=function(self, key)
		rawset(self, key, key)

		geterrorhandler()("Expositum (Debug): Missing entry for '" .. tostring(key) .. "'")

		return key
	end
})

local L = EXT.Localization

-- Help

L["help.faq.stack-size.question"] = "What does \"Max. Stack Size\" mean in a tooltip?"
L["help.faq.stack-size.answer"] = "It is the number of copies of an item that fit in one stack. \"Hide Stack Size 1\" hides this line for items that do not stack."
L["help.faq.expansion.question"] = "Can the tooltip show an expansion's full name?"
L["help.faq.expansion.answer"] = "Yes. With \"Show Expansion\" enabled, \"Expansion Display\" can show the badge, the full name, or both."
L["help.faq.missing-details.question"] = "Why are some details missing from an item tooltip?"
L["help.faq.missing-details.answer"] = "The available details depend on the item and the game version. Some details may also be missing while WoW loads the item data."
L["help.faq.item-id.question"] = "What is an item ID?"
L["help.faq.item-id.answer"] = "An item ID is the number WoW uses to identify an item. It can help locate the item in external databases."
L["help.faq.layout.question"] = "What is the difference between \"Two Columns\" and \"Left-Aligned\"?"
L["help.faq.layout.answer"] = "\"Two Columns\" places labels on the left and values on the right. \"Left-Aligned\" places each value directly after its label."

-- Options

L["options.general"] = "General Options"
L["options.general.minimap-button.name"] = "Minimap Button"
L["options.general.minimap-button.tooltip"] = "Shows the minimap button."
L["options.general.debug-mode.name"] = "Debug Mode"
L["options.general.debug-mode.tooltip"] = "Shows debug messages for the selected level in the chat."
L["options.general.debug-mode.level.name"] = "Debug Level"
L["options.general.debug-mode.level.tooltip"] = "Basic shows important messages. Advanced also shows technical details."
L["options.general.debug-mode.level.value.basic"] = "Basic"
L["options.general.debug-mode.level.value.advanced"] = "Advanced"

L["options.tooltip"] = "Tooltip"
L["options.tooltip.section.display"] = "Display"
L["options.tooltip.section.item-info"] = "Item Information"
L["options.tooltip.layout.name"] = "Alignment"
L["options.tooltip.layout.tooltip"] = "Arranges Expositum's additional information in two columns or left-aligned as \"Label: Value\"."
L["options.tooltip.layout.columns"] = "Two Columns"
L["options.tooltip.layout.left"] = "Left-Aligned"
L["options.tooltip.expansion.name"] = "Show Expansion"
L["options.tooltip.expansion.tooltip"] = "Shows the item's expansion in the tooltip."
L["options.tooltip.expansion-display.name"] = "Expansion Display"
L["options.tooltip.expansion-display.tooltip"] = "Displays the expansion as a badge, a name, or both."
L["options.tooltip.expansion-display.both"] = "Badge and Name"
L["options.tooltip.expansion-display.badge"] = "Badge Only"
L["options.tooltip.expansion-display.name-only"] = "Name Only"
L["options.tooltip.category.name"] = "Show Category"
L["options.tooltip.category.tooltip"] = "Shows the item's category in the tooltip."
L["options.tooltip.rarity.name"] = "Show Quality"
L["options.tooltip.rarity.tooltip"] = "Shows the item's quality in the tooltip."
L["options.tooltip.item-level.name"] = "Show Item Level"
L["options.tooltip.item-level.tooltip"] = "Shows the item level in the tooltip."
L["options.tooltip.item-id.name"] = "Show Item ID"
L["options.tooltip.item-id.tooltip"] = "Displays the item's numeric ID in the tooltip."
L["options.tooltip.max-stack-size.name"] = "Show Maximum Stack Size"
L["options.tooltip.max-stack-size.tooltip"] = "Displays the maximum number of items per stack, not the quantity currently owned."
L["options.tooltip.hide-single-stack.name"] = "Hide Stack Size 1"
L["options.tooltip.hide-single-stack.tooltip"] = "Only displays the maximum stack size for stackable items, so non-stackable items do not show 1."
L["options.tooltip.blank-line-position.name"] = "Blank Lines"
L["options.tooltip.blank-line-position.tooltip"] = "Choose where to insert blank lines around the additional item information."
L["options.tooltip.blank-line-position.none"] = "None"
L["options.tooltip.blank-line-position.top"] = "Before"
L["options.tooltip.blank-line-position.bottom"] = "After"
L["options.tooltip.blank-line-position.both"] = "Before and After"

-- General

L["minimap-button.tooltip"] = "|cnLINK_FONT_COLOR:Right-click|r to open the options."

-- Tooltip

L["tooltip.expansion"] = "Expansion"
L["tooltip.category"] = "Category"
L["tooltip.rarity"] = "Quality"
L["tooltip.item-level"] = "Item Level"
L["tooltip.item-id"] = "Item ID"
L["tooltip.max-stack-size"] = "Max. Stack Size"
