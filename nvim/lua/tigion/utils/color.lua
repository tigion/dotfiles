local M = {}

---Limits a value between min and max.
---@param value number
---@param min number
---@param max number
---@return number
local function limit(value, min, max) return math.min(math.max(value, min), max) end

---Limits a value between 0 and 255.
---@param value number
---@return number
local function limit_rgb(value) return limit(value, 0, 255) end

---Limits a value between 0 and 100.
---@param value number
---@return number
local function limit_percent(value) return limit(value, 0, 100) end

---Limits a value between 0 and 1.
---@param value number
---@return number
local function limit_alpha(value) return limit(value, 0, 1) end

---Converts HSL values to RGB values.
-- https://www.w3.org/TR/css-color-3/#hsl-color
---@param h integer The hue value in degrees.
---@param s integer The saturation value in percent.
---@param l integer The lightness value in percent.
---@return integer, integer, integer
local function hsl_to_rgb(h, s, l)
  h, s, l = h % 360, s / 100, l / 100
  if h < 0 then h = h + 360 end
  local function f(n)
    local k = (n + h / 30) % 12
    local a = s * math.min(l, 1 - l)
    return l - a * math.max(-1, math.min(k - 3, 9 - k, 1))
  end
  return f(0) * 255, f(8) * 255, f(4) * 255
end

---Converts HEX string to RGB values.
---@param hex string The hexadecimal value in the format #rrggbb.
---@return table # The RGB values in the format { r = integer, g = integer, b = integer }.
local function hex_to_rgb(hex)
  return {
    r = tonumber(hex:sub(2, 3), 16),
    g = tonumber(hex:sub(4, 5), 16),
    b = tonumber(hex:sub(6, 7), 16),
  }
end

---Converts the RGB values to a HEX string.
---@param r integer The red value.
---@param g integer The green value.
---@param b integer The blue value.
---@return string # The hexadecimal value in the format #rrggbb.
function M.rgb_to_hex(r, g, b)
  r, g, b = limit_rgb(r), limit_rgb(g), limit_rgb(b)
  return string.format('#%02x%02x%02x', r, g, b)
end

---Converts the RGBA values to a HEX string.
---@param r integer The red value.
---@param g integer The green value.
---@param b integer The blue value.
---@param a number The alpha value in the range 0-1.
---@return string # The hexadecimal value in the format #rrggbb.
function M.rgba_to_hex(r, g, b, a)
  r, g, b = limit_rgb(r), limit_rgb(g), limit_rgb(b)
  a = limit_alpha(a)
  return string.format('#%02x%02x%02x', r * a, g * a, b * a)
end

---Converts the HSL values to a HEX string.
---@param h integer The hue value in degrees.
---@param s integer The saturation value in percent.
---@param l integer The lightness value in percent.
---@return string # The hexadecimal value in the format #rrggbb.
function M.hsl_to_hex(h, s, l)
  s, l = limit_percent(s), limit_percent(l)
  local r, g, b = hsl_to_rgb(h, s, l)
  return string.format('#%02x%02x%02x', r, g, b)
end

---Converts the HSLA values to a HEX string.
---@param h integer The hue value in degrees.
---@param s integer The saturation value in percent.
---@param l integer The lightness value in percent.
---@param a number The alpha value in the range 0-1.
---@return string # The hexadecimal value in the format #rrggbb.
function M.hsla_to_hex(h, s, l, a)
  s, l = limit_percent(s), limit_percent(l)
  a = limit_alpha(a)
  local r, g, b = hsl_to_rgb(h, s, l)
  return string.format('#%02x%02x%02x', r * a, g * a, b * a)
end

---Converts CMYK values to a HEX string.
---@param c integer The cyan value in percent.
---@param m integer The magenta value in percent.
---@param y integer The yellow value in percent.
---@param k integer The black value in percent.
---@return string # The hexadecimal value in the format #rrggbb.
function M.cmyk_to_hex(c, m, y, k)
  c, m, y, k = limit_percent(c), limit_percent(m), limit_percent(y), limit_percent(k)
  c, m, y, k = c / 100, m / 100, y / 100, k / 100
  local r = 255 * (1 - c) * (1 - k)
  local g = 255 * (1 - m) * (1 - k)
  local b = 255 * (1 - y) * (1 - k)
  return string.format('#%02x%02x%02x', r, g, b)
end

---A table with named colors and their corresponding hex color.
local named_colors = {
  green = '#008000',
  orange = '#ffa500',
  red = '#ff0000',
}

---Returns a list of named colors as Lua patterns.
---@return table
function M.named_colors_pattern()
  local patterns = {}
  for name, _ in pairs(named_colors) do
    table.insert(patterns, string.format('[\'"]()%s()[\'"]', name))
  end
  return patterns
end

---Converts named color to HEX string.
---@param name string The name of the color.
---@return string # The hexadecimal value in the format #rrggbb.
function M.named_to_hex(name) return named_colors[name] or '#ffffff' end

---Mixes two HEX strings with a certain weighting.
---@param hex1 string The first hexadecimal value in the format #rrggbb.
---@param hex2 string The second hexadecimal value in the format #rrggbb.
---@param weight number The weight of the second color in the range 0-1.
---@return string # The hexadecimal value in the format #rrggbb.
function M.mix_hex_colors(hex1, hex2, weight)
  weight = limit_alpha(weight)
  local rgb1 = hex_to_rgb(hex1)
  local rgb2 = hex_to_rgb(hex2)
  local r = math.floor((rgb1.r * (1 - weight) + rgb2.r * weight) + 0.5)
  local g = math.floor((rgb1.g * (1 - weight) + rgb2.g * weight) + 0.5)
  local b = math.floor((rgb1.b * (1 - weight) + rgb2.b * weight) + 0.5)
  return M.rgb_to_hex(r, g, b)
end

return M
