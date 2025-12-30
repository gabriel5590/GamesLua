Nuvems = {}
Nuvems.Nuvem1 = {}
Nuvems.Nuvem1.__index = Nuvems.Nuvem1

Nuvems.Nuvem2 = {}
Nuvems.Nuvem2.__index = Nuvems.Nuvem2

function Nuvems.Nuvem1:new()
	local obj = {
		x = 0,
		y = 0,
		sprite = love.graphics.newImage('sprites/nuvems/nuvem1.png')
	}
	setmetatable(obj, Nuvems.Nuvem1)
	return obj
end

function Nuvems.Nuvem1:mover(dt)
	local newPosition = math.random(0, 300)
	moverNuvems(dt,nuvem1, 90, newPosition)
end

function Nuvems.Nuvem1:draw()
	love.graphics.draw(self.sprite, self.x, self.y)
end
function Nuvems.Nuvem2:new()
	local obj = {
		x = 0,
		y = 100, 
		sprite = love.graphics.newImage('sprites/nuvems/nuvem2.png')
	}
	setmetatable(obj, Nuvems.Nuvem2)
	return obj
end

function Nuvems.Nuvem2:mover(dt)
	local newPosition = math.random(0, 400)
	moverNuvems(dt, nuvem2, 50, newPosition)
end



function Nuvems:updateAll(dt)
	self.Nuvem1:mover(dt)
	self.Nuvem2:mover(dt)
end

function Nuvems:drawAll()
	love.graphics.draw(nuvem1.sprite, nuvem1.x, nuvem1.y)
	love.graphics.draw(nuvem2.sprite, nuvem2.x, nuvem2.y)
end

function moverNuvems(dt, nuvem, velocidade, position)
	nuvem.x = nuvem.x - velocidade * dt
	if nuvem.x < - 100 then
		nuvem.y = position
		nuvem.x= 1280
	end
end

function nuvems()
	nuvem1 = Nuvems.Nuvem1:new()
	nuvem2 = Nuvems.Nuvem2:new()


end
return Nuvems
