# Disclaimer

This API is very EARLY IN DEVELOPMENT, it is very likely **BUGGY** and **UNSTABLE**.

If you find any bugs, please report them in the github issues or in the thread of the FiguraMC discord for this API.

# How to download

Simply click the `<> Code` button, then the `Download ZIP` button.

![A screenshot showing the instructions above.](docs/downloadInstructions.png)

# tickTween

Automatic interpolation between ticks! set the position, rotation and scale of things every tick and let tickTween handle the render logic for you.

```lua
local tickTween = require("tickTween")

function events.tick()
    tickTween:startTick()
    -- Set the transform of things here by using
	-- tickTween:setPartPos, tickTween:setPartRot,
	-- and other similar functions.
    tickTween:endTick()
end

function events.render(delta)
    tickTween:render(delta)
end

function events.world_render(delta)
    tickTween:world_render(delta)
end
```

# How to use

- [Getting started](docs/gettingStarted.md)
- [All functions](docs/functions.md)

If you're having trouble using this API, don't be afraid to ask me for help!

# Features

- **Quaternion interpolation**. This API uses quaternions behind the scenes, no gimball lock in sight!
- **Custom values**. You can interpolate more than just model part!
- **Teleporting**. Choose if and when you want to skip interpolation for as specific part in a specific tick.