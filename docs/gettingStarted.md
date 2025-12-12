# Getting the script
Download the script and put it in your avatar

To do so, Simply click the `<> Code` button, then the `Download ZIP` button.

![A screenshot showing the instructions above.](downloadInstructions.png)

Then, extract the zip and put `tickTween.lua` in the same folder as your `avatar.json` (you can put it in a sub folder if you want to be more organized, but this tutorial will assume you haven't).

# Basic setup

`require` the api and fill in `events.tick`, `events.render` and `events.world_render` like so:

```lua
local tickTween = require("tickTween")

function events.tick()
    tickTween:startTick()
    
	-- All your tick code goes here.

    tickTween:endTick()
end

-- You can omit this if you only plan to ise this API for world parented parts.
function events.render(delta)
    tickTween:render(delta)
end

-- You can omit this if none the parts you plan to use this API with are world parented.
function events.world_render(delta)
    tickTween:world_render(delta)
end
```

# Example: Sending something to space! (smoothly)

Let's say you have a model with the following hierarchy

![A screenshot of blockbench showing the following hierarchy: root>Cube>cube](exampleModelHierarchy.png)

To make it smoothy move up, simply store the cube in a variable (this is not necessary but it makes the code more readable)

```lua
local cube = models.model.root.Cube
```

and then replace `-- All your tick code goes here.` from the previous section with the following:

```lua
tickTween:setPartPos(cube, tickTween:getPartPos(cube) + vec(0, 1, 0))
```

you should now should see the cube move up smoothly from your feet every time you reload your avatar

# Getting the cube back

Lets make the cube come back when it gets too high.

We'll do so by adding a check like so:

```lua
tickTween:setPartPos(cube, tickTween:getPartPos(cube) + vec(0, 1, 0))
if tickTween:getPartPos(playerCube).y > 70 then
	tickTween:setPartPos(cube, vec(0, 0, 0))
end
```

As you can see, it is perfectly fine to call `setPartPos` and `getPartPos` multiple times.

You should now see the cube flying back down really fast to your feet when it gets too high.

# I don't want to see it fly back, I want it to teleport instantly to the bottom!

No problem! we can achieve this with `teleportPart`

```lua
tickTween:setPartPos(cube, tickTween:getPartPos(cube) + vec(0, 1, 0))
if tickTween:getPartPos(playerCube).y > 70 then
	tickTween:setPartPos(cube, vec(0, 0, 0))
	tickTween:teleportPart() -- Skip interpolation for this part in this tick
end
```

Now, the cube won't visibly fly back to our feet, it wil just teleport there.

# Dealing with rotation, possible pitfalls

Lets try making the cube rotate around the Y axis

```lua
tickTween:setPartPos(cube, tickTween:getPartPos(cube) + vec(0, 1, 0))
tickTween:setPartRot(cube, tickTween:getPartRot(cube) + vec(0, 10, 0)) -- Rotating
if tickTween:getPartPos(playerCube).y > 70 then
	tickTween:setPartPos(cube, vec(0, 0, 0))
	tickTween:teleportPart()
end
```

This code will work for a bit but then the cube will start doing weird things.

Why? Because this api uses **quaternions** behind the scenes, and converting between quaternions and euler angles (what Figura uses, and by extension, the `setPartRot` and `getPartRot`) functions comes with some jank.

Sadly, the bast way to fix it is to keep track of the rotation in our own variable like so:

```lua
local yRot = 0
```

This declaration should go **OUSTIDE** the `events.tick` function.

Now we can use this variable like so:

```lua
tickTween:setPartPos(cube, tickTween:getPartPos(cube) + vec(0, 1, 0))
tickTween:setPartRot(cube, tickTween:getPartRot(cube) + vec(0, yRot, 0))
if tickTween:getPartPos(playerCube).y > 70 then
	tickTween:setPartPos(cube, vec(0, 0, 0))
	tickTween:teleportPart()
end
```

# Animation blending using custom values

Let's say you have a a standing animation called `stand` and a walking animation called `walk`

Let's blend between them!

To start, we have to make sure they're playing:

```lua
local alwaysPlayingAnims = {
	"stand",
	"walk",
}

for i, animName in ipairs(alwaysPlayingAnims) do
	local anim = animations.model[animName]
	anim:play()
end
```

**IMPORTANT:** this code should go OUTSIDE of all functions

Let's now register custom values using tickTween, and bind them the the animations's blend

```lua
-- Don't forget to require this API!
local tickTween = require("tickTween")

local alwaysPlayingAnims = {
	"stand",
	"walk",
}

for i, animName in ipairs(alwaysPlayingAnims) do
	local anim = animations.model[animName]
	anim:play()
	-- This function will be called constantly by tickTween,
	-- it's what links the value with the animation's blend
	local function setBlend(value)
		anim:blend(value)
	end
	-- Register the value, and link it with the function.
	-- Notice the .. " blend", this will make it so this value's
	-- name is whatever the animation's name is plus " blend",
	-- so walk will be stand will be "stand blend" and walk will
	-- be "walk blend".
	tickTween:createValue(animName .. " blend", 0, setBlend)
	-- No need to manually set the animations blend to 0,
	-- calling createValue implicitly calls setBlend
end
```

Now that we have the custom values, let's actually use them!

``` lua
function events.tick()
	tickTween:startTick()
	local velocity = player:getVelocity()
	local speed = velocity:length()
	local walkBlend = speed / 0.21585 -- 0.21585 is the vanilla walk speed.
	tickTween:setValue("walk blend", walkBlend)
	tickTween:endTick()
end
```

Your finished script should look like so:

```lua
local tickTween = require("tickTween")

local alwaysPlayingAnims = {
	"stand",
	"walk",
}

for i, animName in ipairs(alwaysPlayingAnims) do
	local anim = animations.model[animName]
	anim:play()
	-- This function will be called constantly by tickTween,
	-- it's what links the value with the animation's blend
	local function setBlend(value)
		anim:blend(value)
	end
	-- Register the value, and link it with the function.
	-- Notice the .. " blend", this will make it so this value's
	-- name is whatever the animation's name is plus " blend",
	-- so walk will be stand will be "stand blend" and walk will
	-- be "walk blend".
	tickTween:createValue(animName .. " blend", 0, setBlend)
	-- No need to manually set the animations blend to 0,
	-- calling createValue implicitly calls setBlend
end

function events.tick()
	tickTween:startTick()
	local velocity = player:getVelocity()
	local speed = velocity:length()
	local walkBlend = speed / 0.21585 -- 0.21585 is the vanilla walk speed.
	tickTween:setValue("walk blend", walkBlend)
	tickTween:setValue("stand blend", 1 - walkBlend)
	tickTween:endTick()
end

function events.render(delta)
    tickTween:render(delta)
end
```

Now, the standing animation plays when standing, and progressively turns into the walking animation as you pick up speed.

## Problems with this animation blending example

There are many issues with this code, such as:
- It only handles 2 animations
- It doesn't handle moving faster than normal walking speed
- It takes vertical speed into account
- etc.

Fixing thees issues is left as an exercise ti the reader, the point of this is to be a minimal example so people can understand what custom values do.

# Closing thoughts

This should cover all the basic features of this API, if you want to see a ful list of what functions are available, you can do so [here](functions.md).