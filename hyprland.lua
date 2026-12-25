-- define variables
workspaces = {
    { key = 'a', name = 'terminal' },
    { key = 's', name = 'browser' },
    { key = 'd', name = 'media' },
    { key = 'f', name = 'games' },
}

mainMod = 'ALT'
scriptMod = 'SUPER'

-- import modules
require('modules.autostart')

require('modules.config')
require('modules.animations')

require('modules.layouts')
require('modules.workspaces')
require('modules.windows')

require('modules.keybinds')
