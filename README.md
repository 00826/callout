# callout
vector-based callout type

```lua
local callout = require(callout)

local options = { "a", "b", "c", "d" }

--- create callout `c` with initial rotation to place the 1st option at the top
local c = callout.create(#options, -math.pi*0.5) 

...

--- UserInputService:GetMouseLocation()
local mouselocation: () -> Vector2
--- guiobject.AbsolutePosition + (guiobject.AbsoluteSize * 0.5) - GuiService:GetGuiInset()
local wheelscreenabsoluteposition: () -> Vector2

...

local a = mouselocation()
local b = wheelscreenabsoluteposition()

--- assume conversion to vector type
local unit = vector.normalize(a - b)

...

c.pointer = unit
local index, value = callout.resolve(c)
local selected = options[index]

--- 1, vector, "a"
```

カ callout by 00826 / overflowed