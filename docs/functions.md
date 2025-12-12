Here you can find the list of all functions you can use with this API.

# Warning

Functions that are not listed here **SHOULD NOT BE USED**.

# Functions

## `startTick()`

**Returns** `nil`

This function **MUST** be called at the **START** of every tick, **BEFORE** any of the `setPart...`, `getPart...` or `setValue` functions are called.

## `endTick()`

**Returns** `nil`

This function **MUST** be called at the **END** of every tick, **AFTER** any of the `setPart...`, `getPart...` or `setValue` functions are called.

## `render(delta)`

Parameter|Type|Description
-|-|-
delta|`number`| The `delta` input of `events.render` should be passed as this parameter.

**Returns** `nil`

This function must be called in `events.render()`, but can be omitted if all the parts that are affected by this API are world parented.

Example:

```lua
function events.render(delta)
	tickTween:render(delta)
end
```

## `world_render(delta)`

Parameter|Type|Description
-|-|-
delta|`number`| The `delta` input of `events.world_render` should be passed as this parameter.

**Returns** `nil`

This function must be called in `events._world_render()`, but can be omitted if none of the parts that are affected by this API are world parented.

Example:

```lua
function events.world_render(delta)
	tickTween:world_render(delta)
end
```

## `setPartPos(part, pos)`

Parameter|Type|Description
-|-|-
part|`ModelPart`| The model part to move.
pos|`Vector3`| What position it will interpolate to.

**Returns** `nil`

Sets the position `part` will interpolate to over the duration of this tick.

## `setPartRot(part, rot)`

Parameter|Type|Description
-|-|-
part|`ModelPart`| The model part to rotate.
rot|`Vector3`| What rotation it will interpolate to.

**Returns** `nil`

Sets the rotation `part` will interpolate to over the duration of this tick.

## `setPartQuat(part, quat)`

Parameter|Type|Description
-|-|-
part|`ModelPart`| The model part to rotate.
rot|`Vector4`| What rotation it will interpolate to represented as a quaternion.

Like `setPartRot` but works with quaternions instead of euler angles.

This function is uses less instructions than `setPartRot`, since this API works with quaternions internally.

## `setPartScale(part, scale)`

Parameter|Type|Description
-|-|-
part|`ModelPart`| The model part to scale.
rot|`Vector3`| What scale it will interpolate to.

**Returns** `nil`

Sets the scale `part` will interpolate to over the duration of this tick.

## `getPartPos(part)`

Parameter|Type|Description
-|-|-
part|`ModelPart`| The model part to get the position of.

**Returns** `Vector3`

Returns whatever position was set for this part with `setPartPos`. If no position was set, returns the actual position of the part.

## `getPartRot(part)`

Parameter|Type|Description
-|-|-
part|`ModelPart`| The model part to get the rotation of.

**Returns** `Vector3`

Returns whatever rotation was set for this part with `setPartRot`. If no rotation was set, returns the actual rotation of the part.

**WARNING:** This function won't always return the same vector that was set with `setPartRot`, this is due to the fact that this API uses quaternions internally.

## `getPartQuat(part)`

Parameter|Type|Description
-|-|-
part|`ModelPart`| The model part to get the rotation of.

**Returns** `Vector4`

Like `getPartRot` but works with quaternions instead of euler angles.

This function is uses less instructions than `getPartRot`, since this API works with quaternions internally.

## `getPartScale(part)`

Parameter|Type|Description
-|-|-
part|`ModelPart`| The model part to get the scale of.

**Returns** `Vector3`

Returns whatever scale was set for this part with `setPartScale`. If no scale was set, returns the actual scale of the part.

## `teleportPart(part)`

Parameter|Type|Description
-|-|-
part|`ModelPart`| The part to teleport.

**Returns** `nil`

Makes this part skip interpolation for this tick and instead jump to whatever was set with the `setPart...` functions.

This function should be called **AFTER** the `setPart...` functions.

## `teleportPartPos(part)`

Parameter|Type|Description
-|-|-
part|`ModelPart`| The part to teleport.

**Returns** `nil`

Like `teleportPart`, but only affects the position of the part.

## `teleportPartRot(part)`

Parameter|Type|Description
-|-|-
part|`ModelPart`| The part to teleport.

**Returns** `nil`

Like `teleportPart`, but only affects the rotation of the part.

## `teleportPartScale(part)`

Parameter|Type|Description
-|-|-
part|`ModelPart`| The part to teleport.

**Returns** `nil`

Like `teleportPart`, but only affects the scale of the part.

## `createValue(name, starting_value, on_change, world)`

Parameter|Type|Description
-|-|-
name|`string`| The name that will be used to refer to this value.
starting_value|`number`| What to set this value's starting number as.
update_func|`function`| Function that will be continuously called. It will take a number input representing the interpolated number of this value.
world|`boolean` or `nil`| Wether this value will be processed in render or world render. Defaults to `false`.

**Returns** `nil`

Creates a custom value that will be interpolated between ticks.

See also `setValue` (the function right below this one).

**NOTE:** Only numbers are supported as custom interpolated values. If there's enough demand, I'll add support for vectors and quaternions

**NOTE:** There is currently no `getValue` function, I'll add it if there's enough demand for it.

Example:
```lua
local function setWalkAnimBlend(value)
	animations.model.walk:blend(value)
end

tickTween:createValue("walk_anim_blend", 0, setWalkAnimBlend)
```

## `setValue(name, value)`

Parameter|Type|Description
-|-|-
name|`string`| The name of the value to modify, this should match the name set with `createValue`.
starting_value|`number`| What this value should interpolate to.

Like the `setPart` functions, but for custom values.

## `teleportValue(name)`

Parameter|Type|Description
-|-|-
name|`string`| The name of the value to teleport, this should match the name set with `createValue`.

Like `teleportPart` but for custom values.