# On This Day

A badge plugin. Open **Badge** and it's there after your own badges: something that happened on today's date in
history, with the year in big numbers. There's a different one for every day of the year, 29 February included.

The 366 events are kept on the device, one file per month (`m01.lua` to `m12.lua`), so it works without WiFi and
only loads the current month. They lean towards science, space, inventions, exploration, books and famous
birthdays, and are written to be fine to show anyone.

The badge picks the biggest font the day's event fits in. It needs the clock to be set; until then it says so. It
keeps no data files and has no permissions.

To change an event, edit its line in that month's file: the year, a space, then what happened (plain ASCII, about
70 characters at most so it fits on the badge).
