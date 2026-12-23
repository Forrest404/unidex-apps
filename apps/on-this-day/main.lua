-- On This Day: a badge plugin. Something that happened on today's date in history, from a list of 366 kept on the
-- device (one file per month, so only this month's is loaded). Nothing is saved and nothing goes online.
local MONTHS = { "January", "February", "March", "April", "May", "June", "July", "August", "September",
                 "October", "November", "December" }

-- The fonts to try for the event, biggest first: how far apart its lines go, and how tall it is above and below
-- the baseline.
local FONTS = {
  { name = "medium", gap = 23, up = 15, down = 6 },
  { name = "small", gap = 18, up = 11, down = 5 },
  { name = "tiny", gap = 14, up = 9, down = 4 },
}
local TEXT_TOP, TEXT_BOTTOM, TEXT_W = 104, 188, 176

-- Splits text into lines no wider than w in that font, without drawing it. nil if it needs more than max lines.
local function lines(text, font, w, max)
  local out, line = {}, ""
  for word in text:gmatch("%S+") do
    if unidex.width(word, font) > w then return nil end
    local joined = line == "" and word or line .. " " .. word
    if unidex.width(joined, font) <= w then
      line = joined
    else
      out[#out + 1] = line
      line = word
    end
  end
  if line ~= "" then out[#out + 1] = line end
  if #out > max then return nil end
  return out
end

-- The event, centred in the space below the year, in the biggest font it fits.
local function drawEvent(text)
  local space = TEXT_BOTTOM - TEXT_TOP
  for _, f in ipairs(FONTS) do
    local max = (space - f.up - f.down) // f.gap + 1
    local ls = lines(text, f.name, TEXT_W, max)
    if ls or f.name == "tiny" then
      ls = ls or { text }  -- never happens with the list as it is, but draw something rather than nothing
      local height = f.up + (#ls - 1) * f.gap + f.down
      local y = TEXT_TOP + (space - height) // 2 + f.up
      for i, l in ipairs(ls) do unidex.centered(y + (i - 1) * f.gap, l, f.name) end
      return
    end
  end
end

function badge()
  -- A thick frame with a black band across the top: it keeps its shape in the picker's small thumbnail.
  unidex.rect(4, 4, 192, 192)
  unidex.rect(5, 5, 190, 190)
  unidex.fill(4, 4, 192, 28)
  unidex.centered(24, "ON THIS DAY", "bold", "white")

  local t = unidex.time()
  if not t.valid then  -- no date yet: say so rather than show the wrong day
    unidex.centered(96, "Clock not set", "bold")
    unidex.centered(120, "Settings > Date & time")
    return
  end

  local events = require(string.format("m%02d", t.month))
  local year, text = (events[t.day] or ""):match("^(%d+) (.+)$")
  unidex.centered(54, t.day .. " " .. MONTHS[t.month], "bold")
  if not year then
    unidex.centered(120, "Nothing for today", "medium")
    return
  end
  unidex.centered(90, year, "large")
  unidex.fill(80, 98, 40, 2)
  drawEvent(text)
end
