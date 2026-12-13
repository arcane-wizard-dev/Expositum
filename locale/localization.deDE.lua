local _, EXT = ...

if EXT.State and EXT.State.libraryIncompatible then return end

if GetLocale() ~= "deDE" then return end

local L = EXT.Localization

-- Help

L["help.faq.stack-size.question"] = "Was bedeutet „Max. Stapelgröße“ im Tooltip?"
L["help.faq.stack-size.answer"] = "Die Zahl gibt an, wie viele Exemplare des Gegenstands in einen Stapel passen. Mit „Stapelgröße 1 ausblenden“ entfällt diese Zeile bei Gegenständen, die sich nicht stapeln lassen."
L["help.faq.expansion.question"] = "Kann die Erweiterung als ausgeschriebener Name erscheinen?"
L["help.faq.expansion.answer"] = "Ja. Wenn „Erweiterung anzeigen“ eingeschaltet ist, lässt sich unter „Erweiterungsanzeige“ zwischen Kürzel, ausgeschriebenem Namen und beidem wählen."
L["help.faq.missing-details.question"] = "Warum fehlen bei manchen Gegenständen einzelne Informationen?"
L["help.faq.missing-details.answer"] = "Welche Angaben verfügbar sind, hängt vom Gegenstand und der Spielversion ab. Solange WoW die Gegenstandsdaten noch lädt, können einzelne Angaben fehlen."
L["help.faq.item-id.question"] = "Was ist eine Gegenstands-ID?"
L["help.faq.item-id.answer"] = "Die Gegenstands-ID ist eine Nummer, mit der WoW einen Gegenstand identifiziert. Sie erleichtert die Suche nach dem Gegenstand in externen Datenbanken."
L["help.faq.layout.question"] = "Was ist der Unterschied zwischen „Zweispaltig“ und „Linksbündig“?"
L["help.faq.layout.answer"] = "Bei „Zweispaltig“ stehen die Bezeichnungen links und die Werte rechts. Bei „Linksbündig“ folgt der Wert direkt auf die Bezeichnung."

-- Options

L["options.general"] = "Allgemeine Einstellungen"
L["options.general.minimap-button.name"] = "Minimap-Button"
L["options.general.minimap-button.tooltip"] = "Zeigt den Minimap-Button an."
L["options.general.debug-mode.name"] = "Debugmodus"
L["options.general.debug-mode.tooltip"] = "Zeigt Debugmeldungen der ausgewählten Stufe im Chat an."
L["options.general.debug-mode.level.name"] = "Debugstufe"
L["options.general.debug-mode.level.tooltip"] = "Einfach zeigt wichtige Meldungen. Erweitert zeigt zusätzlich technische Details."
L["options.general.debug-mode.level.value.basic"] = "Einfach"
L["options.general.debug-mode.level.value.advanced"] = "Erweitert"

L["options.tooltip"] = "Tooltip"
L["options.tooltip.section.display"] = "Darstellung"
L["options.tooltip.section.item-info"] = "Gegenstandsinformationen"
L["options.tooltip.layout.name"] = "Ausrichtung"
L["options.tooltip.layout.tooltip"] = "Zeigt Expositums Zusatzinformationen zweispaltig oder linksbündig als „Bezeichnung: Wert“ an."
L["options.tooltip.layout.columns"] = "Zweispaltig"
L["options.tooltip.layout.left"] = "Linksbündig"
L["options.tooltip.expansion.name"] = "Erweiterung anzeigen"
L["options.tooltip.expansion.tooltip"] = "Zeigt die Erweiterung des Gegenstands im Tooltip an."
L["options.tooltip.expansion-display.name"] = "Erweiterungsanzeige"
L["options.tooltip.expansion-display.tooltip"] = "Zeigt die Erweiterung als Kürzel, Name oder beides an."
L["options.tooltip.expansion-display.both"] = "Kürzel und Name"
L["options.tooltip.expansion-display.badge"] = "Nur Kürzel"
L["options.tooltip.expansion-display.name-only"] = "Nur Name"
L["options.tooltip.category.name"] = "Kategorie anzeigen"
L["options.tooltip.category.tooltip"] = "Zeigt die Gegenstandskategorie im Tooltip an."
L["options.tooltip.rarity.name"] = "Qualität anzeigen"
L["options.tooltip.rarity.tooltip"] = "Zeigt die Gegenstandsqualität im Tooltip an."
L["options.tooltip.item-level.name"] = "Gegenstandsstufe anzeigen"
L["options.tooltip.item-level.tooltip"] = "Zeigt die Gegenstandsstufe im Tooltip an."
L["options.tooltip.item-id.name"] = "Gegenstands-ID anzeigen"
L["options.tooltip.item-id.tooltip"] = "Zeigt die numerische ID des Gegenstands im Tooltip an."
L["options.tooltip.max-stack-size.name"] = "Maximale Stapelgröße anzeigen"
L["options.tooltip.max-stack-size.tooltip"] = "Zeigt die maximal mögliche Anzahl pro Stapel an, nicht die aktuell vorhandene Menge."
L["options.tooltip.hide-single-stack.name"] = "Stapelgröße 1 ausblenden"
L["options.tooltip.hide-single-stack.tooltip"] = "Zeigt die maximale Stapelgröße nur bei stapelbaren Gegenständen an, sodass bei nicht stapelbaren Gegenständen keine 1 erscheint."
L["options.tooltip.blank-line-position.name"] = "Leerzeilen"
L["options.tooltip.blank-line-position.tooltip"] = "Wähle, wo Leerzeilen im Tooltip erscheinen. „Oben“ und „Unten“ beziehen sich auf den Block mit den zusätzlichen Gegenstandsinformationen."
L["options.tooltip.blank-line-position.none"] = "Keine"
L["options.tooltip.blank-line-position.top"] = "Oben"
L["options.tooltip.blank-line-position.bottom"] = "Unten"
L["options.tooltip.blank-line-position.both"] = "Oben und unten"

-- General

L["minimap-button.tooltip"] = "|cnLINK_FONT_COLOR:Rechtsklick|r zum Öffnen der Einstellungen."

-- Tooltip

L["tooltip.expansion"] = "Erweiterung"
L["tooltip.category"] = "Kategorie"
L["tooltip.rarity"] = "Qualität"
L["tooltip.item-level"] = "Gegenstandsstufe"
L["tooltip.item-id"] = "Gegenstands-ID"
L["tooltip.max-stack-size"] = "Max. Stapelgröße"
