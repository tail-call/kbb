---Thing for spawning guys
---@class Spawner: Object2D, core.class
---@field pos core.Vector
---@field timer number
---@field slimes Guy[]
---@field spawn fun(obj: Object2D) Spawns a unit
---@field __module "Spawner"
---# Methods
---@field update fun(self: Spawner, dt: number)
---@field onGuyRemoved fun(self: Spawner, game: Game, entity: Object2D)

local Guy = require 'Guy'

local Spawner = Class {
  ...,
  slots = { '!pos', '!spawn', 'timer', 'slimes' },
  ---@type Spawner
  ---@diagnostic disable-next-line: missing-fields
  index = {
    onGuyRemoved = function (self, game, entity)
      local newSlimes = {}
      for _, slime in ipairs(self.slimes) do
        if slime ~= entity then
          table.insert(newSlimes, slime)
          break
        end
      end
      self.slimes = newSlimes
    end,
    update = function (self, dt)
      -- XXX: use core.Timer
      self.timer = self.timer + dt
      if self.timer >= 5 then
        self.timer = 0
        if #self.slimes < 5 then
          local slime = Guy.makeSlime(self.pos)
          table.insert(self.slimes, slime)
          self.spawn(slime)
        end
      end
    end,
  },
}

function Spawner.init(obj)
  obj.timer = obj.timer or 0
  obj.slimes = obj.slimes or {}
end

return Spawner