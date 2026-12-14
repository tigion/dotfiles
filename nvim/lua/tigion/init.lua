-- NOTE: Experimental UI2. Needs testing.
--       - syntax highlight in command line
-- require('vim._core.ui2').enable({})

-- Core
require('tigion.core')

-- Plugins
require('tigion.utils.plugin').refresh_stats()
require('tigion.utils.plugin').fetch_updates()
IS_ALLOWED_PLUGIN = require('tigion.utils.check').is_allowed_host()
