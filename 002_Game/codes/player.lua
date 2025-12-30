local Player = {}
Player.__index = Player

function Player:new()
	local obj = {
		posicaoX = 100,
		posicaoY = 200,
		vida = 10,
		velocidade = 200,
		frameAtual = 1,
		podePular= true,
		velocidadeAnim = 0.15,
		tempoAnim = 0,
		estado = 'idle'
		}
		
		obj.colisao = world:newBSGRectangleCollider(obj.posicaoX, obj.posicaoY, 40, 50, 10)
		obj.colisao:setFixedRotation(true)
		obj.colisao:setCollisionClass('Player')
		
		obj.anims = {}
		obj.anims.idle = {
			love.graphics.newImage('sprites/player/idle/1.png'),
			love.graphics.newImage('sprites/player/idle/2.png'),
			love.graphics.newImage('sprites/player/idle/3.png'),
			love.graphics.newImage('sprites/player/idle/4.png'),
			love.graphics.newImage('sprites/player/idle/5.png')
		}
		obj.anims.moving = {
			love.graphics.newImage('sprites/player/run/1.png'),
			love.graphics.newImage('sprites/player/run/2.png'),
			love.graphics.newImage('sprites/player/run/3.png'),
			love.graphics.newImage('sprites/player/run/4.png'),
			love.graphics.newImage('sprites/player/run/5.png'),
			love.graphics.newImage('sprites/player/run/6.png')
		
		}
	setmetatable(obj, Player)
	return obj
end


function Player:anim(dt)
	self.tempoAnim = self.tempoAnim + dt
	if self.tempoAnim > self.velocidadeAnim then
		self.tempoAnim = 0
		self.frameAtual = self.frameAtual + 1
		local animAtual = self.anims[self.estado]
		if self.frameAtual >= #animAtual then
			self.frameAtual = 1
		end
	end
end

function Player:movimento()
	local vx, vy = 0
	movendo = false
	scalex = 2 
	if love.keyboard.isDown('d', 'right') then
		vx = player.velocidade
		movendo = true
		self.estado = 'moving'
	elseif love.keyboard.isDown('a', 'left') then
		vx = self.velocidade * -1
		self.estado = "moving"
		scalex = -2
	else
		self.estado = 'idle'
	end
	
	
	local _, y = player.colisao:getLinearVelocity()
	player.colisao:setLinearVelocity(vx, y)
	local cx, cy = player.colisao:getPosition()
	player.posicaoX = cx
	player.posicaoY = cy
	
	if math.abs(y) < 1 then
		player.podePular = true
	end
end

function Player:updateAll(dt)
	player:movimento()
	player:anim(dt)

end
function Player:draw()
	local img = self.anims[self.estado][self.frameAtual]
	local scaley = 2
	love.graphics.draw(img, self.posicaoX, self.posicaoY, 0, scalex, scaley, img:getWidth() / 2, img:getHeight() / 2)
end

return Player
