local sti = require 'requires/sti'
local wf = require 'requires/windfield'
local Player = require 'codes/player'
local Nuvems = require 'codes/nuvems'
local Inimigo = require 'codes/inimigo'

function love.load()
	love.graphics.setDefaultFilter('nearest', 'nearest')
	world = wf.newWorld(0,0)
	world:addCollisionClass('Player')
	world:addCollisionClass('Inimigo')
	player = Player:new()
	inimigo = Inimigo:new()
	nuvems()
end


function love.update(dt)
	world:update(dt)
	player:updateAll(dt)
	Nuvems:updateAll(dt)
	inimigo:updateAll(dt)
end

function love.draw()
	world:draw()
	player:draw()
	Nuvems:drawAll()
	inimigo:draw()
end
