local Lumen = loadstring(game:HttpGet("https://raw.githubusercontent.com/Dreamyzone/lumen-ui/refs/heads/main/LumenV2Library%20(6).lua"))()

local Window = Lumen:CreateWindow({
	Title = "Lumen Demo",
	Author = "Lumen V2",
	Icon = "wrench",
	Theme = "Dark", -- Dark, Light, Rose, Plant, Red, Indigo (any casing)
	Glass = 0,
	ToggleKey = Enum.KeyCode.RightShift,
})

-- Header tags (top bar)
local VersionTag = Window:Tag({ Title = "v2.0" })
Window:Tag({ Title = "Demo", Color = Color3.fromHex("#16a34a") })

---------------------------------------------------------------------
-- Sidebar: Elements
---------------------------------------------------------------------
Window:Section("Elements")

---------------------------------------------------------------------
-- Tab: Basics (Paragraph, Button, Toggle, Checkbox, Divider, Space)
---------------------------------------------------------------------
local Basics = Window:Tab({ Title = "Basics", Icon = "home" })

Basics:Paragraph({
	Title = "Paragraph",
	Desc = "Plain text block. It can also carry buttons underneath.",
	Buttons = {
		{
			Title = "Notify",
			Callback = function()
				Window:Notify({ Title = "Hello", Content = "Called from a paragraph button.", Icon = "check", Duration = 3 })
			end,
		},
		{
			Title = "Dialog",
			Callback = function()
				Window:Dialog({
					Title = "Paragraph dialog",
					Content = "Dialogs sit on top of the window.",
					Icon = "info",
					Buttons = {
						{ Title = "Cancel", Variant = "Secondary" },
						{ Title = "OK", Variant = "Primary" },
					},
				})
			end,
		},
	},
})

Basics:Divider()

Basics:Button({
	Title = "Button",
	Desc = "A normal glass button.",
	Icon = "mouse-pointer",
	Callback = function()
		Window:Notify({ Title = "Button", Content = "Clicked!", Duration = 2 })
	end,
})

Basics:Button({
	Title = "Prominent button",
	Desc = "Filled, iOS-style.",
	Style = "Prominent",
	Callback = function()
		Window:Notify({ Title = "Prominent", Content = "Filled button clicked.", Duration = 2 })
	end,
})

Basics:Space(12)

Basics:Toggle({
	Title = "Toggle",
	Desc = "Stretches while pressed.",
	Flag = "DemoToggle",
	Value = true,
	Callback = function(v)
		print("Toggle:", v)
	end,
})

Basics:Toggle({
	Title = "Toggle with thumb icon",
	Desc = "Icon sits inside the thumb (WindUI style).",
	Icon = "zap",
	Value = false,
	Callback = function(v)
		print("Icon toggle:", v)
	end,
})

Basics:Toggle({
	Title = "Checkbox",
	Desc = "Type = \"Checkbox\".",
	Type = "Checkbox",
	Value = true,
	Callback = function(v)
		print("Checkbox:", v)
	end,
})

---------------------------------------------------------------------
-- Tab: Sliders
---------------------------------------------------------------------
local Sliders = Window:Tab({ Title = "Sliders", Icon = "sliders-horizontal" })

Sliders:Slider({
	Title = "Slider",
	Flag = "DemoSlider",
	Value = { Min = 0, Max = 100, Default = 40 },
	Callback = function(v)
		print("Slider:", v)
	end,
})

Sliders:Slider({
	Title = "With tooltip",
	Desc = "IsTooltip shows the value above the thumb while dragging.",
	IsTooltip = true,
	Value = { Min = 0, Max = 200, Default = 80 },
})

Sliders:Slider({
	Title = "Float step",
	Step = 0.25,
	Value = { Min = 0, Max = 5, Default = 1.5 },
})

Sliders:Slider({
	Title = "No textbox",
	IsTextbox = false,
	Value = { Min = 0, Max = 10, Default = 5 },
})

Sliders:Slider({
	Title = "With icons",
	Icons = { From = "sun", To = "sun" },
	IsTextbox = false,
	Value = { Min = 0, Max = 100, Default = 60 },
})

Sliders:Slider({
	Title = "Dynamic slider",
	Desc = "Springy, Control Center-style.",
	Dynamic = true,
	Value = { Min = 0, Max = 100, Default = 50 },
})

local LockedSlider = Sliders:Slider({
	Title = "Lock / Unlock",
	Desc = "Controlled by the buttons below.",
	Value = { Min = 0, Max = 100, Default = 25 },
})

Sliders:Button({
	Title = "Lock slider",
	Callback = function()
		LockedSlider:Lock()
	end,
})
Sliders:Button({
	Title = "Unlock slider",
	Callback = function()
		LockedSlider:Unlock()
	end,
})
Sliders:Button({
	Title = "Slider:SetMax(50)  /  Set(10)",
	Callback = function()
		LockedSlider:SetMax(50)
		LockedSlider:Set(10)
	end,
})

---------------------------------------------------------------------
-- Tab: Dropdowns
---------------------------------------------------------------------
local Drops = Window:Tab({ Title = "Dropdowns", Icon = "list" })

Drops:Dropdown({
	Title = "Single select",
	Flag = "DemoMode",
	Values = { "Easy", "Normal", "Hard", "Insane" },
	Value = "Normal",
	Callback = function(v)
		print("Mode:", v)
	end,
})

Drops:Dropdown({
	Title = "Multi select",
	Flag = "DemoFeatures",
	Multi = true,
	Values = { "Sound", "Particles", "Shadows", "Bloom" },
	Value = { "Sound" },
	Callback = function(v)
		print("Features:", table.concat(v, ", "))
	end,
})

Drops:Dropdown({
	Title = "AllowNone",
	Desc = "Click the selected item again to clear it.",
	AllowNone = true,
	Values = { "Red", "Green", "Blue" },
	Value = "Green",
})

Drops:Dropdown({
	Title = "Search bar + wide menu",
	SearchBarEnabled = true,
	MenuWidth = 240,
	Values = { "Apple", "Banana", "Cherry", "Dragonfruit", "Elderberry", "Fig", "Grape" },
	Value = 1, -- number = index into Values
})

local LockedDrop = Drops:Dropdown({
	Title = "Lock / Unlock",
	Values = { "A", "B", "C" },
	Value = "A",
})
Drops:Button({
	Title = "Lock dropdown",
	Callback = function()
		LockedDrop:Lock()
	end,
})
Drops:Button({
	Title = "Unlock dropdown",
	Callback = function()
		LockedDrop:Unlock()
	end,
})
Drops:Button({
	Title = "Refresh values",
	Callback = function()
		LockedDrop:Refresh({ "X", "Y", "Z" })
	end,
})

---------------------------------------------------------------------
-- Tab: Inputs (Input, Textarea, Keybind, Colorpicker)
---------------------------------------------------------------------
local Inputs = Window:Tab({ Title = "Inputs", Icon = "keyboard" })

Inputs:Input({
	Title = "Input",
	Flag = "DemoName",
	Placeholder = "Type here...",
	Callback = function(v)
		print("Input:", v)
	end,
})

Inputs:Input({
	Title = "Textarea",
	Type = "Textarea",
	Placeholder = "Multi-line text...",
})

Inputs:Keybind({
	Title = "Keybind",
	Flag = "DemoKey",
	Value = "E",
	Callback = function(key)
		print("Key:", key)
	end,
})

Inputs:Colorpicker({
	Title = "Colorpicker",
	Flag = "DemoAccent",
	Value = Color3.fromHex("#0091ff"),
	Callback = function(c)
		print("Color:", c)
	end,
})

---------------------------------------------------------------------
-- Tab: Sections (collapsible group inside a tab)
---------------------------------------------------------------------
local Groups = Window:Tab({ Title = "Sections", Icon = "layers" })

local Open = Groups:Section({ Title = "Open section", Desc = "Collapsible, starts open.", Opened = true })
Open:Toggle({ Title = "Inside a section", Value = true })
Open:Slider({ Title = "Also inside", Value = { Min = 0, Max = 10, Default = 3 } })

local Closed = Groups:Section({ Title = "Closed section", Opened = false })
Closed:Button({
	Title = "Hidden button",
	Callback = function()
		Window:Notify({ Title = "Section", Content = "You found me.", Duration = 2 })
	end,
})
Closed:Dropdown({ Title = "Hidden dropdown", Values = { "One", "Two" }, Value = "One" })

---------------------------------------------------------------------
-- Tab: Icons (full Lucide set, loaded on first use)
---------------------------------------------------------------------
local IconTab = Window:Tab({ Title = "Icons", Icon = "lucide:sparkles" })

IconTab:Paragraph({
	Title = "Lucide icons",
	Desc = "Any Lucide name works as Icon = \"name\" (or \"lucide:name\"): tabs, buttons, toggles, notifications, dialogs, slider ends. "
		.. "Other sets from the same loader work too, e.g. \"solar:wind-bold\" or \"sfsymbols:HouseFill\".",
})

for _, name in ipairs({ "house", "cpu", "shield-check", "gamepad-2", "eye", "crosshair", "map-pin", "database" }) do
	IconTab:Button({
		Title = name,
		Icon = name,
		Callback = function()
			Window:Notify({ Title = name, Content = "Icon = \"" .. name .. "\"", Icon = name, Duration = 3 })
		end,
	})
end

IconTab:Input({
	Title = "Try any icon name",
	Desc = "Type a Lucide name and press Enter.",
	Placeholder = "e.g. flame, rocket, ghost, volume-2",
	Callback = function(name)
		if name and name ~= "" then
			Window:Notify({ Title = name, Content = "Rendered with Icon = \"" .. name .. "\"", Icon = name, Duration = 4 })
		end
	end,
})

-- your own images win over Lucide
Lumen:AddIcons({ logo = "rbxassetid://7733954760" })
IconTab:Button({ Title = "Custom icon via AddIcons", Icon = "logo" })

---------------------------------------------------------------------
-- Sidebar: Window
---------------------------------------------------------------------
Window:Divider()
Window:Section("Window")

local Fx = Window:Tab({ Title = "Notifications", Icon = "bell" })

Fx:Button({
	Title = "Notify (title only)",
	Callback = function()
		Window:Notify({ Title = "Just a title", Duration = 3 })
	end,
})
Fx:Button({
	Title = "Notify (icon + content)",
	Callback = function()
		Window:Notify({
			Title = "Download complete",
			Content = "Your file was saved. Hover to pause the timer, click to dismiss.",
			Icon = "check",
			Duration = 5,
		})
	end,
})
Fx:Button({
	Title = "Notify x4 (stack)",
	Callback = function()
		for i = 1, 4 do
			Window:Notify({ Title = "Notification " .. i, Content = "Stacked card number " .. i, Icon = "bell", Duration = 4 + i })
			task.wait(0.25)
		end
	end,
})
Fx:Button({
	Title = "Dialog (3 buttons)",
	Callback = function()
		Window:Dialog({
			Title = "Delete everything?",
			Content = "This cannot be undone.",
			Icon = "trash",
			Buttons = {
				{ Title = "Cancel", Variant = "Secondary" },
				{ Title = "Maybe", Variant = "Secondary", Callback = function() print("maybe") end },
				{
					Title = "Delete",
					Variant = "Primary",
					Callback = function()
						Window:Notify({ Title = "Deleted", Duration = 2 })
					end,
				},
			},
		})
	end,
})
Fx:Button({
	Title = "Rename the version tag",
	Callback = function()
		VersionTag:SetTitle("v2." .. math.random(1, 99))
	end,
})

local Look = Window:Tab({ Title = "Appearance", Icon = "palette" })

Look:Dropdown({
	Title = "Theme",
	Desc = "Window:SetTheme switches live.",
	Values = Lumen:GetThemes(),
	Value = "Dark",
	Callback = function(name)
		Window:SetTheme(name)
	end,
})
Look:Slider({
	Title = "Glass",
	Desc = "0 = solid, 100 = very see-through.",
	Value = { Min = 0, Max = 100, Default = 0 },
	Callback = function(v)
		Window:SetGlass(v / 100)
	end,
})
Look:Paragraph({
	Title = "Toggle key",
	Desc = "Press RightShift to hide or show the window (it shrinks into the island).",
})

---------------------------------------------------------------------
-- Sidebar: Config
---------------------------------------------------------------------
Window:Divider()
Window:Section("Config")

local Cfg = Window:Tab({ Title = "Configs", Icon = "save" })
Cfg:ConfigManager() -- builds the whole save / load / delete / autoload UI

Cfg:Divider()
Cfg:Paragraph({
	Title = "Config API",
	Desc = "Only elements with a Flag are saved. These buttons use the same functions you can call from code.",
	Buttons = {
		{
			Title = "Quick save",
			Callback = function()
				local ok, err = Lumen:SaveConfigFile("quick")
				Window:Notify({ Title = ok and "Saved 'quick'" or "Failed", Content = err, Duration = 2 })
			end,
		},
		{
			Title = "Quick load",
			Callback = function()
				local ok, err = Lumen:LoadConfigFile("quick")
				Window:Notify({ Title = ok and "Loaded 'quick'" or "Failed", Content = err, Duration = 2 })
			end,
		},
		{
			Title = "Print list",
			Callback = function()
				print("Storage:", Lumen:ConfigStorage())
				print("Configs:", table.concat(Lumen:ListConfigs(), ", "))
				print("Autoload:", Lumen:GetAutoload())
			end,
		},
	},
})

Cfg:Button({
	Title = "Destroy UI",
	Style = "Prominent",
	Callback = function()
		Window:Destroy()
	end,
})

Window:SelectTab(1)

-- Call this LAST, after every flagged element exists.
Lumen:LoadAutoload()
Window:Notify({ Title = "Ready", Content = "Storage: " .. Lumen:ConfigStorage(), Icon = "check", Duration = 4 })
