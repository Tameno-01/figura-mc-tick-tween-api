local tickTween = require("tickTween")

local worldCube = models.model.World.CubeWorld
local playerCube = models.model.root.CubePlayer

local playerCubeRot = 0

function events.entity_init()
	worldCube:setPos(player:getPos() * 16)
end

function events.tick()
	tickTween:startTick()

	-- World cube
	tickTween:setPartPos(worldCube, math.lerp(tickTween:getPartPos(worldCube), player:getPos() * 16, 0.2))

	--player cube
	tickTween:setPartPos(playerCube, tickTween:getPartPos(playerCube) + vec(0, 1, 0))
	playerCubeRot = playerCubeRot + 10
	tickTween:setPartRot(playerCube, vec(0, playerCubeRot, 0))
	tickTween:setPartScale(playerCube, tickTween:getPartScale(playerCube) + vec(0.1, 0.1, 0.1))
	if tickTween:getPartPos(playerCube).y > 70 then
		tickTween:setPartPos(playerCube, vec(0, 32, 0))
		playerCubeRot = 0
		tickTween:setPartRot(playerCube, vec(0, 0, 0))
		tickTween:setPartScale(playerCube, vec(1, 1, 1))
		tickTween:teleportPart(playerCube)
	end


	tickTween:endTick()
end

function events.render(delta)
	tickTween:render(delta)
end

function events.world_render(delta)
	tickTween:world_render(delta)
end