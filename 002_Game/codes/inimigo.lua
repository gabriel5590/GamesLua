local Inimigo = {}
Inimigo.__index = Inimigo

function Inimigo:new()
	local obj = {
		x = 0,
		y = 0,
		vida = 100,
		velocidade = 100,

	}
	obj.colisao = world:newBSGRectangleCollider(obj.x,obj.y, 50,100,10)
	obj.colisao:setFixedRotation(true)
	obj.colisao:setCollisionClass('Inimigo')
	
	obj.anims = {}
	obj.anims.idle = {
		love.graphics.newImage('sprites/enemy/idle/1.png'),
		love.graphics.newImage('sprites/enemy/idle/2.png'),
		love.graphics.newImage('sprites/enemy/idle/3.png'),
		love.graphics.newImage('sprites/enemy/idle/4.png')
	}
	obj.anims.right = {
		love.graphics.newImage('sprites/enemy/run/1.png'),
		love.graphics.newImage('sprites/enemy/run/2.png'),
		love.graphics.newImage('sprites/enemy/run/3.png'),
		love.graphics.newImage('sprites/enemy/run/4.png'),
		love.graphics.newImage('sprites/enemy/run/5.png'),
		love.graphics.newImage('sprites/enemy/run/6.png')
	}
	obj.estado = 'idle'
	obj.frameAtual = 1
	obj.velocidadeAnim = 0.15
	obj.tempoAnim = 0
	setmetatable(obj, Inimigo)
	return obj

end

function Inimigo:anim(dt)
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

 function Inimigo:movimento()
	isMoving = false

	local cx, cy = self.colisao:getPosition()
	local dx = player.posicaoX - cx
	local dy = player.posicaoY - cy
	local distance = math.sqrt(dx * dx + dy * dy)
	if distance < 400 then
		local x = (dx / distance) * self.velocidade
		local y = (dy / distance) * self.velocidade  
		self.colisao:setLinearVelocity(x,y)
		self.estado = 'right'
		if player.posicaoX > self.x then
			scalex = 2
		else
			scalex = -2
		end
	else
		self.estado = 'idle'
		self.colisao:setLinearVelocity(0,0)
	end
	
	self.x = cx
	self.y = cy
	
 end
 
function Inimigo:updateAll(dt)
	self:anim(dt)
	self:movimento()
end
function Inimigo:draw()
	local img = self.anims[self.estado][self.frameAtual]
	local scaley = 2
	love.graphics.draw(img, self.x, self.y, 0, scalex,scaley, img:getWidth( ) / 2, img:getHeight() / 2)
end

return Inimigo
