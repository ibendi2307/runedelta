local CyanSoul, super = Class(Soul)

local CYAN = {0, 1, 1}
local RED = {1, 0, 0}

function CyanSoul:init(x, y, color)
    super.init(self, x, y, color)

    self:setColor(CYAN)
    self.graze_collider.collidable = false
    self.allow_focus = false
    self.spin_body_collider = CircleCollider(self, 0, 0, 14)

    self.facing = "down"
    self.facing_angle = math.pi / 2
    self.base_rotation = 0
    self.current_rotation = 0
    self.sprite.rotation = 0

    self.speed = 3

    self.charge_time = 0
    self.full_charge_time = 0.80
    self.charge_start_time = 0.10
    self.charge_sound_time = 0.20
    self.charge_sfx = nil

    self.spinning = false
    self.spin_timer = 0
    self.afterimage_timer = 0
    self.spin_from_rotation = 0
    self.spin_angle = 0
    self.spin_duration = 0
    self.full_spin_duration = 0.48 / 1.10

    self.controls_locked = false
    self.cyan_active = true
end

function CyanSoul:setCyanActive(active)
    self.cyan_active = active ~= false
    self:setColor(self.cyan_active and CYAN or RED)
    self.speed = self.cyan_active and 3 or 4
    self:stopChargeSound()
    self.charge_time = 0
    if self.spin_visual and self.spin_visual.parent then self.spin_visual:remove() end
    self.spin_visual = nil

    self.facing = "down"
    self.facing_angle = math.pi / 2
    self.base_rotation = 0
    self.current_rotation = 0
    self.spinning = false
    self.sprite.rotation = 0
end

function CyanSoul:setControlsLocked(locked)
    self.controls_locked = locked
    if locked then
        self:stopChargeSound()
        self.charge_time = 0
        self.spinning = false
        if self.spin_visual and self.spin_visual.parent then self.spin_visual:remove() end
        self.spin_visual = nil
        self.current_rotation = 0
        self.sprite.rotation = 0
    end
end

function CyanSoul:transitionTo(x, y, should_destroy)
    super.transitionTo(self, x, y, should_destroy)
end

function CyanSoul:doMovement()
    if self.controls_locked then
        self.moving_x, self.moving_y = 0, 0
        return
    end
    if not self.cyan_active then
        self.speed = 4
        self.current_rotation = 0
        self.base_rotation = 0
        self.sprite.rotation = 0
        super.doMovement(self)
        return
    end

    if self.spinning or (self.spin_visual and self.spin_visual.parent) then
        self.speed = 5    
    elseif Input.down("confirm") then
        self.speed = 2    
    else
        self.speed = 3    
    end
    super.doMovement(self)
    if self.spinning and self.spin_visual and self.spin_visual.parent then
        self.spin_visual:syncToSoul(true)
    end
end

function CyanSoul:startChargeSound()
    if self.charge_sfx then return end

    self.charge_sfx = Assets.getSound("chargeshot_charge")
    if not self.charge_sfx then return end
    self.charge_sfx:setLooping(true)
    self.charge_sfx:setPitch(0.1)
    self.charge_sfx:setVolume(0.3)
    self.charge_sfx:play()
end

function CyanSoul:stopChargeSound()
    if self.charge_sfx then
        self.charge_sfx:stop()
        self.charge_sfx = nil
    end
end

function CyanSoul:getChargeTier()
    local progress = Utils.clamp(self.charge_time / self.full_charge_time, 0, 1)
    if progress < 0.25 then return 0 end
    if progress < 0.50 then return 1 end
    if progress < 0.75 then return 2 end
    if progress < 1.00 then return 3 end
    return 4
end

function CyanSoul:startSpin()
    local turns = self:getChargeTier()
    if turns <= 0 then
        self:stopChargeSound()
        return false
    end

    self.spinning = true
    self.spin_timer = 0
    self.afterimage_timer = 0
    local direction = 1
    self.spin_from_rotation = 0
    if Input.down("right") then
        direction = -1
    elseif Input.down("left") then
        direction = 1
    end
    self.spin_angle = direction * (math.pi / 2) * turns
    self.spin_duration = self.full_spin_duration * (turns / 4)
    self.current_rotation = self.spin_from_rotation
    self.sprite.rotation = self.spin_from_rotation

    self.spin_visual = CyanSoulSpin(self, turns, self.spin_duration,
        self.spin_from_rotation, self.spin_angle)
    self:addChild(self.spin_visual)

    self:stopChargeSound()
    Assets.playSound("swing")

    Kristal.callEvent("onCyanSpin", self, turns, self.spin_angle)
    if Game.battle and Game.battle.encounter and Game.battle.encounter.onCyanSpin then
        Game.battle.encounter:onCyanSpin(self, turns, self.spin_angle)
    end

    return true
end

function CyanSoul:updateSpin()
    if not self.spinning then return end

    self.spin_timer = self.spin_timer + DT
    local p = Utils.clamp(self.spin_timer / self.spin_duration, 0, 1)
    local eased = 1 - ((1 - p) * (1 - p))
    self.current_rotation = self.spin_from_rotation + (self.spin_angle * eased)
    self.sprite.rotation = self.current_rotation

    if self.spin_visual and self.spin_visual.parent and self.spin_visual.syncToSoul then
        self.spin_visual:syncToSoul(true)
    end

    if p >= 1 then
        self.spinning = false
        self.spin_timer = 0

        self.current_rotation = 0
        self.sprite.rotation = 0
    end
end

function CyanSoul:updateCharge()
    if Input.released("confirm") then
        if self.charge_time >= (self.full_charge_time * 0.25) and not self.spinning then
            self:startSpin()
        else
            self:stopChargeSound()
        end
        self.charge_time = 0
        return
    end

    if Input.down("confirm") and not self.spinning then
        self.charge_time = self.charge_time + DT

        if self.charge_time >= self.charge_sound_time then
            self:startChargeSound()
            if self.charge_sfx then
                local p = Utils.clamp((self.charge_time - self.charge_sound_time) /
                    (self.full_charge_time - self.charge_sound_time), 0, 1)
                self.charge_sfx:setPitch(0.1 + 0.9 * p)
            end
        end
    elseif not self.spinning then
        self.charge_time = 0
        self:stopChargeSound()
    end
end

function CyanSoul:onCollide(bullet)
    if self.cyan_active and self.spinning and bullet.cyan_knife_destroyable ~= false then
        CyanSoulBreak.destroyBullet(self.spin_visual or self, bullet)
        return
    end
    super.onCollide(self, bullet)
end

function CyanSoul:cutSpinBodyBullets()
    if not self.cyan_active or not self.spinning or not Game.stage then return end

    local cut = {}
    Object.startCache()
    for _, bullet in ipairs(Game.stage:getObjects(Bullet)) do
        if bullet.parent and bullet.collider and bullet.cyan_knife_destroyable ~= false
        and bullet:collidesWith(self.spin_body_collider) then
            cut[#cut + 1] = bullet
        end
    end
    Object.endCache()

    for _, bullet in ipairs(cut) do
        CyanSoulBreak.destroyBullet(self.spin_visual or self, bullet)
    end
end

function CyanSoul:update()
    if self.controls_locked then
        self:stopChargeSound()
        self.charge_time = 0
        super.update(self)
        return
    end

    if self.transitioning then
        super.update(self)
        return
    end

    if self.cyan_active then
        self:updateCharge()
        self:updateSpin()
    else
        self.charge_time = 0
        self:stopChargeSound()
    end

    super.update(self)
    self:cutSpinBodyBullets()
    if self.cyan_active and self.spin_visual and self.spin_visual.parent then
        self.afterimage_timer = self.afterimage_timer + DTMULT
        if self.afterimage_timer >= 2 then
            self.afterimage_timer = 0
            local img = AfterImage(self.sprite, 0.5, 0.025)
            img.physics.speed = 0
            self:addChild(img)
            img.debug_select = false
        end
    end
end

function CyanSoul:draw()
    local r, g, b, a = self:getDrawColor()
    local heart_texture = Assets.getTexture(self.sprite.texture_path)
    local heart_w, heart_h = heart_texture:getDimensions()

    local yellow_timer = (self.charge_time / self.full_charge_time) * 40

    local charge_timer = yellow_timer - 35
    if charge_timer > 0 and not self.spinning then
        local scale = math.abs(math.sin(charge_timer / 10)) + 1
        love.graphics.setColor(r, g, b, a * 0.3)
        love.graphics.draw(heart_texture, 0, 0, self.current_rotation, scale, scale, heart_w/2, heart_h/2)

        scale = math.abs(math.sin(charge_timer / 14)) + 1.2
        love.graphics.setColor(r, g, b, a * 0.3)
        love.graphics.draw(heart_texture, 0, 0, self.current_rotation, scale, scale, heart_w/2, heart_h/2)
    end

    local circle_timer = math.min(yellow_timer - 15, 35)
    if circle_timer > 0 and not self.spinning then
        local circle = Assets.getTexture("cyan_soul/charge")
        love.graphics.setColor(r, g, b, a * (circle_timer / 5))
        for i = 1, 4 do
            local angle = (i * math.pi/2) - (circle_timer * math.rad(5))
            local x = math.cos(angle) * (35 - circle_timer)
            local y = math.sin(angle) * (35 - circle_timer)
            local scale = Utils.clampMap(circle_timer, 0, 35, 4, 2)
            if circle then
                x = x - circle:getWidth()/2 * scale
                y = y - circle:getHeight()/2 * scale
                love.graphics.draw(circle, x, y, 0, scale)
            else
                love.graphics.circle("fill", x, y, 2.5 * scale)
            end
        end
    end

    local old_color = self.color
    if charge_timer > 0 and not self.spinning then
        self.color = {1, 1, 1}
    end
    super.draw(self)
    self.color = old_color
end

function CyanSoul:onRemove(parent)
    self:stopChargeSound()
    if self.spin_visual and self.spin_visual.parent then self.spin_visual:remove() end
    self.sprite.rotation = 0
    super.onRemove(self, parent)
end

return CyanSoul
