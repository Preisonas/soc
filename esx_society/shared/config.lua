Config = {}

Config.Locale = GetConvar('esx:locale', 'en')

Config.EnableESXIdentity = true
Config.MaxSalary = 3500

-- Auto-register societies and their storage. Each entry will create addonaccount,
-- datastore and addoninventory rows if missing, then register the society on start.
Config.AutoSocieties = {
    police = {
        label = 'Police Department'
    }
}

Config.BossMenus = {
    police = {
        coords = vec4(260.6577, -3054.7930, 11.0047, 214.2394),
        label = 'Police Boss Menu',
        distance = 1.5,
        markerDistance = 10.0,
        markerColor = { r = 0, g = 125, b = 255, a = 110 }
    }
}

Config.BossGrades = {
    ['boss'] = true
}

Config.Notify = function(key, source, ...)
    local service = IsDuplicityVersion()
    local description, data
    if ... then
         description = (Config.Notifications[key].description):format(...)
         data = {
            id = Config.Notifications[key].id,
            title = Config.Notifications[key].title,
            description = description,
            position = Config.Notifications[key].position,
            style = Config.Notifications[key].style,
            icon = Config.Notifications[key].icon,
            type = Config.Notifications[key].type,
            iconColor = Config.Notifications[key].iconColor
         }
    end
    lib.notify(service and source or (data or Config.Notifications[key]), service and (data or Config.Notifications[key]))
end
