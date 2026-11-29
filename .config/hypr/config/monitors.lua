-- Monitor layout: the primary (laptop) display eDP-1 sits to the right of
-- the external HDMI-A-1. The blank "preferred" monitor entry was removed
-- because it created a phantom, empty third monitor and overlapped HDMI-A-1
-- at the same 0x0 position.
--
-- Connected at config time: eDP-1 (laptop, 1920x1080@144) and HDMI-A-1
-- (external, 1920x1080@60). These are the two real displays.

hl.monitor({
	output = "eDP-1",
	mode = "1920x1080@144",
	position = "1920x0",
	scale = 1,
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "1920x1080@60",
	position = "0x0",
	scale = 1,
})
