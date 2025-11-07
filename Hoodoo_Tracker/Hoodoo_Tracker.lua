local frame = CreateFrame("Frame")
local groupMembers = {}

local SPELL_ID = 49844 -- ID заклинания "Использование пульта управления Худовара"
local debugMode = false -- Debug выключен по умолчанию

-- Получаем уникальный ключ для персонажа
local playerName = UnitName("player")
local realmName = GetRealmName()
local characterKey = playerName .. "-" .. realmName

-- Система локализации
local L = {
    ruRU = {
        -- Основные сообщения
        ["LOADED"] = "Худовар трекер загружен",
        ["CONFIG_HELP"] = "Используйте /hoodoo config для настроек",
        ["MINIMAP_HELP"] = "Или нажмите на кнопку у миникарты",
        ["SETTINGS_FOR"] = "Настройки сохранены для:",
        ["CURRENT_CHARACTER"] = "Текущий персонаж:",
        ["SERVER"] = "Сервер:",
        ["CURRENT_CHANNEL"] = "Текущий канал:",
        
        -- Каналы
        ["SELF"] = "Только себе",
        ["SAY"] = "Сказать",
        ["YELL"] = "Крик",
        ["PARTY"] = "Группа",
        ["RAID"] = "Рейд",
        ["GUILD"] = "Гильдия",
        ["OFFICER"] = "Офицеры",
        ["WHISPER"] = "Шепот",
        
        -- Сообщения использования
        ["STARTS_USING"] = "начинает использовать",
        ["USES"] = "использует",
        ["HOODOO_PULT"] = "пульт Худовара!",
        ["TRACKER_ALERT"] = "ТРЕКЕР ХУДОВАРА:",
        
        -- Настройки
        ["SETTINGS_TITLE"] = "Настройки Худовар Трекера",
        ["OUTPUT_CHANNEL"] = "Канал вывода:",
        ["PLAYER"] = "Игрок:",
        ["NOTIFICATIONS"] = "Уведомления:",
        ["NOTIFY_START"] = "Уведомлять о начале использования",
        ["NOTIFY_SUCCESS"] = "Уведомлять об успешном использовании",
        ["CLOSE"] = "Закрыть",
        ["TEST"] = "Тест",
        
        -- Команды
        ["COMMANDS"] = "Худовар трекер команды:",
        ["CONFIG_COMMAND"] = "/hoodoo config - открыть настройки",
        ["CHANNEL_COMMAND"] = "/hoodoo channel <канал> - установить канал",
        ["WHISPER_COMMAND"] = "/hoodoo whisper <имя> - установить цель для шепота",
        ["START_COMMAND"] = "/hoodoo start on/off - уведомления о начале",
        ["SUCCESS_COMMAND"] = "/hoodoo success on/off - уведомления об использовании",
        ["TEST_COMMAND"] = "/hoodoo test - тестовое сообщение",
        ["DEBUG_COMMAND"] = "/hoodoo debug - вкл/выкл отладку",
        ["RESCAN_COMMAND"] = "/hoodoo rescan - принудительно обновить список группы",
        ["RESET_COMMAND"] = "/hoodoo reset - сбросить настройки для текущего персонажа",
        ["MINIMAP_COMMAND"] = "ЛКМ по кнопке у миникарты - открыть настройки",
        
        -- Сообщения команд
        ["CHANNEL_SET"] = "Канал установлен:",
        ["WHISPER_TARGET_SET"] = "Цель для шепота установлена:",
        ["INVALID_CHANNEL"] = "Неверный канал. Доступные: SELF, SAY, YELL, PARTY, RAID, GUILD, OFFICER, WHISPER",
        ["SPECIFY_PLAYER"] = "Укажите имя игрока для шепота",
        ["START_NOTIFICATIONS_ON"] = "Уведомления о начале использования: ВКЛ",
        ["START_NOTIFICATIONS_OFF"] = "Уведомления о начале использования: ВЫКЛ",
        ["SUCCESS_NOTIFICATIONS_ON"] = "Уведомления об использовании: ВКЛ",
        ["SUCCESS_NOTIFICATIONS_OFF"] = "Уведомления об использовании: ВЫКЛ",
        ["DEBUG_ON"] = "Режим отладки: ВКЛ",
        ["DEBUG_OFF"] = "Режим отладки: ВЫКЛ",
        ["GROUP_UPDATED"] = "Список группы обновлен",
        ["SETTINGS_RESET"] = "Настройки сброшены до значений по умолчанию для",
        ["USAGE_START"] = "Используйте: /hoodoo start on/off",
        ["USAGE_SUCCESS"] = "Используйте: /hoodoo success on/off",
        
        -- Тултип
        ["TOOLTIP_TITLE"] = "Hoodoo Tracker",
        ["TOOLTIP_LEFT_CLICK"] = "ЛКМ - Настройки",
    },
    enUS = {
        -- Основные сообщения
        ["LOADED"] = "Hoodoo tracker loaded",
        ["CONFIG_HELP"] = "Use /hoodoo config for settings",
        ["MINIMAP_HELP"] = "Or click the minimap button",
        ["SETTINGS_FOR"] = "Settings saved for:",
        ["CURRENT_CHARACTER"] = "Current character:",
        ["SERVER"] = "Server:",
        ["CURRENT_CHANNEL"] = "Current channel:",
        
        -- Каналы
        ["SELF"] = "Self only",
        ["SAY"] = "Say",
        ["YELL"] = "Yell",
        ["PARTY"] = "Party",
        ["RAID"] = "Raid",
        ["GUILD"] = "Guild",
        ["OFFICER"] = "Officer",
        ["WHISPER"] = "Whisper",
        
        -- Сообщения использования
        ["STARTS_USING"] = "starts using",
        ["USES"] = "uses",
        ["HOODOO_PULT"] = "Hoodoo pult!",
        ["TRACKER_ALERT"] = "HOODOO TRACKER:",
        
        -- Настройки
        ["SETTINGS_TITLE"] = "Hoodoo Tracker Settings",
        ["OUTPUT_CHANNEL"] = "Output channel:",
        ["PLAYER"] = "Player:",
        ["NOTIFICATIONS"] = "Notifications:",
        ["NOTIFY_START"] = "Notify about start of usage",
        ["NOTIFY_SUCCESS"] = "Notify about successful usage",
        ["CLOSE"] = "Close",
        ["TEST"] = "Test",
        
        -- Команды
        ["COMMANDS"] = "Hoodoo tracker commands:",
        ["CONFIG_COMMAND"] = "/hoodoo config - open settings",
        ["CHANNEL_COMMAND"] = "/hoodoo channel <channel> - set channel",
        ["WHISPER_COMMAND"] = "/hoodoo whisper <name> - set whisper target",
        ["START_COMMAND"] = "/hoodoo start on/off - start notifications",
        ["SUCCESS_COMMAND"] = "/hoodoo success on/off - success notifications",
        ["TEST_COMMAND"] = "/hoodoo test - test message",
        ["DEBUG_COMMAND"] = "/hoodoo debug - toggle debug mode",
        ["RESCAN_COMMAND"] = "/hoodoo rescan - force update group list",
        ["RESET_COMMAND"] = "/hoodoo reset - reset settings for current character",
        ["MINIMAP_COMMAND"] = "Left click minimap button - open settings",
        
        -- Сообщения команд
        ["CHANNEL_SET"] = "Channel set:",
        ["WHISPER_TARGET_SET"] = "Whisper target set:",
        ["INVALID_CHANNEL"] = "Invalid channel. Available: SELF, SAY, YELL, PARTY, RAID, GUILD, OFFICER, WHISPER",
        ["SPECIFY_PLAYER"] = "Specify player name for whisper",
        ["START_NOTIFICATIONS_ON"] = "Start usage notifications: ON",
        ["START_NOTIFICATIONS_OFF"] = "Start usage notifications: OFF",
        ["SUCCESS_NOTIFICATIONS_ON"] = "Usage notifications: ON",
        ["SUCCESS_NOTIFICATIONS_OFF"] = "Usage notifications: OFF",
        ["DEBUG_ON"] = "Debug mode: ON",
        ["DEBUG_OFF"] = "Debug mode: OFF",
        ["GROUP_UPDATED"] = "Group list updated",
        ["SETTINGS_RESET"] = "Settings reset to default for",
        ["USAGE_START"] = "Use: /hoodoo start on/off",
        ["USAGE_SUCCESS"] = "Use: /hoodoo success on/off",
        
        -- Тултип
        ["TOOLTIP_TITLE"] = "Hoodoo Tracker",
        ["TOOLTIP_LEFT_CLICK"] = "Left click - Settings",
    }
}

-- Выбираем локаль в зависимости от клиента
local clientLocale = GetLocale()
local locale = L[clientLocale] or L.enUS

-- Настройки по умолчанию
local defaultSettings = {
    channel = "OFFICER", -- OFFICER по умолчанию
    whisperTarget = "",
    showStart = true,
    showSuccess = true
}

-- Инициализация сохраненных настроек
if not HoodooTracker_Settings then
    HoodooTracker_Settings = {}
end

-- Убедимся, что настройки для текущего персонажа загружены
if not HoodooTracker_Settings[characterKey] then
    HoodooTracker_Settings[characterKey] = {}
    -- Заполняем настройки по умолчанию
    for k, v in pairs(defaultSettings) do
        HoodooTracker_Settings[characterKey][k] = v
    end
end

local settings = HoodooTracker_Settings[characterKey]

-- Создаем кнопку на миникарте
local minimapButton = CreateFrame("Button", "HoodooTrackerMinimapButton", Minimap)
minimapButton:SetWidth(32)
minimapButton:SetHeight(32)
minimapButton:SetFrameStrata("HIGH")
minimapButton:SetPoint("TOPLEFT", Minimap, "TOPLEFT", -12, -8)
minimapButton:SetMovable(true)
minimapButton:EnableMouse(true)
minimapButton:RegisterForDrag("LeftButton")

-- Текстура кнопки
minimapButton.icon = minimapButton:CreateTexture(nil, "BACKGROUND")
minimapButton.icon:SetWidth(20)
minimapButton.icon:SetHeight(20)
minimapButton.icon:SetPoint("CENTER")
minimapButton.icon:SetTexture("Interface\\Icons\\INV_Misc_EngGizmos_13")

-- Обработчики событий для кнопки
minimapButton:SetScript("OnDragStart", function(self)
    self:StartMoving()
end)

minimapButton:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
end)

minimapButton:SetScript("OnClick", function(self, button)
    if button == "LeftButton" then
        frame:ShowConfig()
    end
end)

minimapButton:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:SetText(locale["TOOLTIP_TITLE"])
    GameTooltip:AddLine(locale["TOOLTIP_LEFT_CLICK"], 1, 1, 1)
    GameTooltip:Show()
end)

minimapButton:SetScript("OnLeave", function(self)
    GameTooltip:Hide()
end)

frame:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED")
frame:RegisterEvent("PLAYER_LOGIN")
frame:RegisterEvent("PLAYER_ENTERING_WORLD")
frame:RegisterEvent("GROUP_ROSTER_UPDATE")
frame:RegisterEvent("RAID_ROSTER_UPDATE")
frame:RegisterEvent("PARTY_MEMBERS_CHANGED")

frame:SetScript("OnEvent", function(self, event, ...)
    if event == "PLAYER_LOGIN" then
        self:Initialize()
    elseif event == "PLAYER_ENTERING_WORLD" then
        self:Initialize()
    elseif event == "GROUP_ROSTER_UPDATE" or event == "RAID_ROSTER_UPDATE" or event == "PARTY_MEMBERS_CHANGED" then
        self:ScanGroupMembers()
    elseif event == "COMBAT_LOG_EVENT_UNFILTERED" then
        self:ParseCombatLog(...)
    end
end)

function frame:Initialize()
    -- Перезагружаем настройки после входа в игру
    if HoodooTracker_Settings and HoodooTracker_Settings[characterKey] then
        settings = HoodooTracker_Settings[characterKey]
    end
    
    self:ScanGroupMembers()
    DEFAULT_CHAT_FRAME:AddMessage("|cFF00FF00" .. locale["LOADED"] .. "|r")
    DEFAULT_CHAT_FRAME:AddMessage("|cFFFFFF00" .. locale["CONFIG_HELP"] .. "|r")
    DEFAULT_CHAT_FRAME:AddMessage("|cFFFFFF00" .. locale["MINIMAP_HELP"] .. "|r")
    DEFAULT_CHAT_FRAME:AddMessage("|cFFFFFF00" .. locale["SETTINGS_FOR"] .. " |r" .. playerName)
    DEFAULT_CHAT_FRAME:AddMessage("|cFFFFFF00" .. locale["CURRENT_CHANNEL"] .. " |r" .. settings.channel)
end

-- Совместимые функции для версии 3.3.0
local function IsInGroup()
    return GetNumPartyMembers() > 0 or GetNumRaidMembers() > 0
end

local function IsInRaid()
    return GetNumRaidMembers() > 0
end

local function GetNumGroupMembers()
    if IsInRaid() then
        return GetNumRaidMembers()
    else
        return GetNumPartyMembers()
    end
end

function frame:ScanGroupMembers()
    groupMembers = {}
    
    local playerName = UnitName("player")
    groupMembers[playerName] = true
    
    if IsInGroup() then
        local prefix = IsInRaid() and "raid" or "party"
        local numMembers = GetNumGroupMembers()
        
        for i = 1, numMembers do
            local unit = prefix .. i
            if UnitExists(unit) then
                local name = UnitName(unit)
                if name and name ~= playerName then
                    groupMembers[name] = true
                end
            end
        end
    end
end

-- Упрощенная функция для парсинга combat log в версии 3.3.0
function frame:ParseCombatLog(...)
    -- В версии 3.3.0 аргументы combat log передаются напрямую
    local timestamp, event, sourceGUID, sourceName, sourceFlags, destGUID, destName, destFlags, spellId, spellName, spellSchool = ...
    
    -- Проверяем нужное заклинание
    if spellId == SPELL_ID and sourceName then
        -- Упрощенная проверка - только по имени в группе
        if groupMembers[sourceName] then
            -- Начало использования (каст)
            if event == "SPELL_CAST_START" and settings.showStart then
                self:ReportHoodooUse(sourceName, locale["STARTS_USING"])
            -- Успешное использование (завершение каста или создание)
            elseif (event == "SPELL_CAST_SUCCESS" or event == "SPELL_CREATE" or event == "SPELL_SUMMON") and settings.showSuccess then
                self:ReportHoodooUse(sourceName, locale["USES"])
            end
        end
    end
end

function frame:ReportHoodooUse(playerName, action)
    local message = string.format("%s %s %s", playerName, action, locale["HOODOO_PULT"])
    
    if settings.channel == "SELF" then
        DEFAULT_CHAT_FRAME:AddMessage("|cFFFF0000" .. locale["TRACKER_ALERT"] .. "|r " .. message)
        UIErrorsFrame:AddMessage("⚠ " .. message, 1.0, 0.1, 0.1, 1.0)
        PlaySound(8959)
    elseif settings.channel == "WHISPER" and settings.whisperTarget ~= "" then
        SendChatMessage(message, "WHISPER", nil, settings.whisperTarget)
    else
        local channel = settings.channel
        if channel == "RAID" and not IsInRaid() then
            channel = "PARTY"
        end
        if (channel == "PARTY" or channel == "RAID") and not IsInGroup() then
            channel = "SAY"
        end
        if channel == "GUILD" and not IsInGuild() then
            channel = "SAY"
        end
        if channel == "OFFICER" and not IsInGuild() then
            channel = "SAY"
        end
        SendChatMessage(message, channel)
    end
end

function frame:ShowConfig()
    if not self.configFrame then
        self.configFrame = CreateFrame("Frame", "HoodooConfigFrame", UIParent)
        self.configFrame:SetWidth(350)
        self.configFrame:SetHeight(400)
        self.configFrame:SetPoint("CENTER")
        self.configFrame:SetBackdrop({
            bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
            edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
            tile = true, tileSize = 32, edgeSize = 32,
            insets = { left = 11, right = 12, top = 12, bottom = 11 }
        })
        self.configFrame:SetBackdropColor(0,0,0,1)
        self.configFrame:SetMovable(true)
        self.configFrame:EnableMouse(true)
        self.configFrame:RegisterForDrag("LeftButton")
        self.configFrame:SetScript("OnDragStart", function() self.configFrame:StartMoving() end)
        self.configFrame:SetScript("OnDragStop", function() self.configFrame:StopMovingOrSizing() end)
        self.configFrame:Hide()
        
        -- Заголовок
        local title = self.configFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        title:SetPoint("TOP", 0, -15)
        title:SetText("|cFFFFFF00" .. locale["SETTINGS_TITLE"] .. "|r")
        
        -- Информация о персонаже
        local charInfo = self.configFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        charInfo:SetPoint("TOP", 0, -35)
        charInfo:SetText("|cFFFFA500" .. locale["CURRENT_CHARACTER"] .. " |r" .. playerName .. " |cFFFFA500" .. locale["SERVER"] .. " |r" .. realmName)
        
        -- Каналы вывода
        local channelsLabel = self.configFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        channelsLabel:SetPoint("TOPLEFT", 20, -60)
        channelsLabel:SetText("|cFFFFA500" .. locale["OUTPUT_CHANNEL"] .. "|r")
        
        -- Чекбоксы для каналов
        self.channelCheckboxes = {}
        local channels = {
            {name = "SELF", text = locale["SELF"], x = 20, y = -90},
            {name = "SAY", text = locale["SAY"], x = 20, y = -120},
            {name = "YELL", text = locale["YELL"], x = 20, y = -150},
            {name = "PARTY", text = locale["PARTY"], x = 20, y = -180},
            {name = "RAID", text = locale["RAID"], x = 20, y = -210},
            {name = "GUILD", text = locale["GUILD"], x = 180, y = -90},
            {name = "OFFICER", text = locale["OFFICER"], x = 180, y = -120},
            {name = "WHISPER", text = locale["WHISPER"], x = 180, y = -150}
        }
        
        for i, channel in ipairs(channels) do
            local checkbox = CreateFrame("CheckButton", nil, self.configFrame, "UICheckButtonTemplate")
            checkbox:SetPoint("TOPLEFT", channel.x, channel.y)
            checkbox:SetChecked(settings.channel == channel.name)
            checkbox.text = checkbox:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
            checkbox.text:SetPoint("LEFT", checkbox, "RIGHT", 5, 0)
            checkbox.text:SetText(channel.text)
            checkbox.name = channel.name
            
            checkbox:SetScript("OnClick", function()
                for j, cb in ipairs(self.channelCheckboxes) do
                    cb:SetChecked(cb.name == channel.name)
                end
                settings.channel = channel.name
                HoodooTracker_Settings[characterKey].channel = channel.name
                
                -- Показываем/скрываем поле для шепота
                if channel.name == "WHISPER" then
                    self.whisperEditBox:Show()
                    self.whisperLabel:Show()
                else
                    self.whisperEditBox:Hide()
                    self.whisperLabel:Hide()
                end
            end)
            
            self.channelCheckboxes[i] = checkbox
        end
        
        -- Поле для шепота
        self.whisperLabel = self.configFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        self.whisperLabel:SetPoint("TOPLEFT", 180, -180)
        self.whisperLabel:SetText("|cFFFFA500" .. locale["PLAYER"] .. "|r")
        
        self.whisperEditBox = CreateFrame("EditBox", nil, self.configFrame, "InputBoxTemplate")
        self.whisperEditBox:SetPoint("TOPLEFT", 180, -200)
        self.whisperEditBox:SetWidth(120)
        self.whisperEditBox:SetHeight(20)
        self.whisperEditBox:SetText(settings.whisperTarget)
        self.whisperEditBox:SetScript("OnTextChanged", function(self)
            local text = self:GetText()
            settings.whisperTarget = text
            HoodooTracker_Settings[characterKey].whisperTarget = text
        end)
        
        -- Настройки уведомлений
        local notificationsLabel = self.configFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        notificationsLabel:SetPoint("TOPLEFT", 20, -250)
        notificationsLabel:SetText("|cFFFFA500" .. locale["NOTIFICATIONS"] .. "|r")
        
        -- Чекбокс для начала использования
        self.startCheckbox = CreateFrame("CheckButton", nil, self.configFrame, "UICheckButtonTemplate")
        self.startCheckbox:SetPoint("TOPLEFT", 20, -280)
        self.startCheckbox:SetChecked(settings.showStart)
        self.startCheckbox.text = self.startCheckbox:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        self.startCheckbox.text:SetPoint("LEFT", self.startCheckbox, "RIGHT", 5, 0)
        self.startCheckbox.text:SetText(locale["NOTIFY_START"])
        self.startCheckbox:SetScript("OnClick", function(self)
            settings.showStart = self:GetChecked()
            HoodooTracker_Settings[characterKey].showStart = settings.showStart
        end)
        
        -- Чекбокс для успешного использования
        self.successCheckbox = CreateFrame("CheckButton", nil, self.configFrame, "UICheckButtonTemplate")
        self.successCheckbox:SetPoint("TOPLEFT", 20, -310)
        self.successCheckbox:SetChecked(settings.showSuccess)
        self.successCheckbox.text = self.successCheckbox:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        self.successCheckbox.text:SetPoint("LEFT", self.successCheckbox, "RIGHT", 5, 0)
        self.successCheckbox.text:SetText(locale["NOTIFY_SUCCESS"])
        self.successCheckbox:SetScript("OnClick", function(self)
            settings.showSuccess = self:GetChecked()
            HoodooTracker_Settings[characterKey].showSuccess = settings.showSuccess
        end)
        
        -- Кнопка закрытия
        local closeBtn = CreateFrame("Button", nil, self.configFrame, "UIPanelButtonTemplate")
        closeBtn:SetWidth(100)
        closeBtn:SetHeight(25)
        closeBtn:SetPoint("BOTTOM", 0, 15)
        closeBtn:SetText(locale["CLOSE"])
        closeBtn:SetScript("OnClick", function() self.configFrame:Hide() end)
        
        -- Кнопка теста
        local testBtn = CreateFrame("Button", nil, self.configFrame, "UIPanelButtonTemplate")
        testBtn:SetWidth(100)
        testBtn:SetHeight(25)
        testBtn:SetPoint("BOTTOM", 0, 45)
        testBtn:SetText(locale["TEST"])
        testBtn:SetScript("OnClick", function() 
            frame:ReportHoodooUse("TestPlayer", locale["USES"])
        end)
    end
    
    -- Обновляем состояние чекбоксов при открытии
    for i, checkbox in ipairs(self.channelCheckboxes) do
        checkbox:SetChecked(settings.channel == checkbox.name)
    end
    
    -- Обновляем видимость поля для шепота
    if settings.channel == "WHISPER" then
        self.whisperEditBox:Show()
        self.whisperLabel:Show()
    else
        self.whisperEditBox:Hide()
        self.whisperLabel:Hide()
    end
    
    -- Обновляем текст в поле для шепота
    self.whisperEditBox:SetText(settings.whisperTarget)
    
    -- Обновляем чекбоксы уведомлений
    self.startCheckbox:SetChecked(settings.showStart)
    self.successCheckbox:SetChecked(settings.showSuccess)
    
    self.configFrame:Show()
end

-- Создаем слаш-команды
SLASH_HOODOOTRACKER1 = "/hoodoo"
SlashCmdList["HOODOOTRACKER"] = function(msg)
    local command, arg1, arg2 = string.split(" ", msg or "")
    command = string.lower(command or "")
    
    if command == "config" then
        frame:ShowConfig()
    elseif command == "channel" then
        local channel = string.upper(arg1 or "")
        local validChannels = {SELF = true, SAY = true, YELL = true, PARTY = true, RAID = true, GUILD = true, OFFICER = true, WHISPER = true}
        
        if validChannels[channel] then
            settings.channel = channel
            HoodooTracker_Settings[characterKey].channel = channel
            DEFAULT_CHAT_FRAME:AddMessage("|cFF00FF00" .. locale["CHANNEL_SET"] .. " |r" .. channel)
            
            if channel == "WHISPER" and arg2 then
                settings.whisperTarget = arg2
                HoodooTracker_Settings[characterKey].whisperTarget = arg2
                DEFAULT_CHAT_FRAME:AddMessage("|cFF00FF00" .. locale["WHISPER_TARGET_SET"] .. " |r" .. arg2)
            end
        else
            DEFAULT_CHAT_FRAME:AddMessage("|cFFFF0000" .. locale["INVALID_CHANNEL"] .. "|r")
        end
    elseif command == "whisper" then
        if arg1 then
            settings.whisperTarget = arg1
            HoodooTracker_Settings[characterKey].whisperTarget = arg1
            DEFAULT_CHAT_FRAME:AddMessage("|cFF00FF00" .. locale["WHISPER_TARGET_SET"] .. " |r" .. arg1)
        else
            DEFAULT_CHAT_FRAME:AddMessage("|cFFFF0000" .. locale["SPECIFY_PLAYER"] .. "|r")
        end
    elseif command == "start" then
        local state = string.lower(arg1 or "")
        if state == "on" then
            settings.showStart = true
            HoodooTracker_Settings[characterKey].showStart = true
            DEFAULT_CHAT_FRAME:AddMessage("|cFF00FF00" .. locale["START_NOTIFICATIONS_ON"] .. "|r")
        elseif state == "off" then
            settings.showStart = false
            HoodooTracker_Settings[characterKey].showStart = false
            DEFAULT_CHAT_FRAME:AddMessage("|cFF00FF00" .. locale["START_NOTIFICATIONS_OFF"] .. "|r")
        else
            DEFAULT_CHAT_FRAME:AddMessage("|cFFFF0000" .. locale["USAGE_START"] .. "|r")
        end
    elseif command == "success" then
        local state = string.lower(arg1 or "")
        if state == "on" then
            settings.showSuccess = true
            HoodooTracker_Settings[characterKey].showSuccess = true
            DEFAULT_CHAT_FRAME:AddMessage("|cFF00FF00" .. locale["SUCCESS_NOTIFICATIONS_ON"] .. "|r")
        elseif state == "off" then
            settings.showSuccess = false
            HoodooTracker_Settings[characterKey].showSuccess = false
            DEFAULT_CHAT_FRAME:AddMessage("|cFF00FF00" .. locale["SUCCESS_NOTIFICATIONS_OFF"] .. "|r")
        else
            DEFAULT_CHAT_FRAME:AddMessage("|cFFFF0000" .. locale["USAGE_SUCCESS"] .. "|r")
        end
    elseif command == "test" then
        frame:ReportHoodooUse("TestPlayer", locale["USES"])
    elseif command == "debug" then
        debugMode = not debugMode
        DEFAULT_CHAT_FRAME:AddMessage("|cFF00FF00" .. (debugMode and locale["DEBUG_ON"] or locale["DEBUG_OFF"]) .. "|r")
        if debugMode then
            DEFAULT_CHAT_FRAME:AddMessage("|cFFFF0000DEBUG: Режим отладки включен|r")
        end
    elseif command == "rescan" then
        frame:ScanGroupMembers()
        DEFAULT_CHAT_FRAME:AddMessage("|cFF00FF00" .. locale["GROUP_UPDATED"] .. "|r")
    elseif command == "reset" then
        -- Сброс настроек для текущего персонажа
        HoodooTracker_Settings[characterKey] = {}
        for k, v in pairs(defaultSettings) do
            HoodooTracker_Settings[characterKey][k] = v
        end
        settings = HoodooTracker_Settings[characterKey]
        DEFAULT_CHAT_FRAME:AddMessage("|cFF00FF00" .. locale["SETTINGS_RESET"] .. " |r" .. playerName)
    else
        DEFAULT_CHAT_FRAME:AddMessage("|cFF00FF00" .. locale["COMMANDS"] .. "|r")
        DEFAULT_CHAT_FRAME:AddMessage("|cFFFFA500" .. locale["CONFIG_COMMAND"] .. "|r")
        DEFAULT_CHAT_FRAME:AddMessage("|cFFFFA500" .. locale["CHANNEL_COMMAND"] .. "|r")
        DEFAULT_CHAT_FRAME:AddMessage("|cFFFFA500" .. locale["WHISPER_COMMAND"] .. "|r")
        DEFAULT_CHAT_FRAME:AddMessage("|cFFFFA500" .. locale["START_COMMAND"] .. "|r")
        DEFAULT_CHAT_FRAME:AddMessage("|cFFFFA500" .. locale["SUCCESS_COMMAND"] .. "|r")
        DEFAULT_CHAT_FRAME:AddMessage("|cFFFFA500" .. locale["TEST_COMMAND"] .. "|r")
        DEFAULT_CHAT_FRAME:AddMessage("|cFFFFA500" .. locale["DEBUG_COMMAND"] .. "|r")
        DEFAULT_CHAT_FRAME:AddMessage("|cFFFFA500" .. locale["RESCAN_COMMAND"] .. "|r")
        DEFAULT_CHAT_FRAME:AddMessage("|cFFFFA500" .. locale["RESET_COMMAND"] .. "|r")
        DEFAULT_CHAT_FRAME:AddMessage("|cFFFFA500" .. locale["MINIMAP_COMMAND"] .. "|r")
        DEFAULT_CHAT_FRAME:AddMessage("|cFFFFA500" .. locale["CURRENT_CHARACTER"] .. " |r" .. playerName .. " |cFFFFA500" .. locale["SERVER"] .. " |r" .. realmName)
        DEFAULT_CHAT_FRAME:AddMessage("|cFFFFA500" .. locale["CURRENT_CHANNEL"] .. " |r" .. settings.channel)
    end
end

-- Инициализация при загрузке
if IsLoggedIn() then
    frame:Initialize()
else
    frame:RegisterEvent("PLAYER_LOGIN")
end