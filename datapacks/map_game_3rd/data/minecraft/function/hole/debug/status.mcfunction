##
## 洞洞墙：查看当前状态、共享数据与个人数据
##
tellraw @s ["§6[洞洞墙调试] §7state=",{"score":{"name":"hole.state","objective":"state"}}," §7round=",{"score":{"name":"hole.round","objective":"board"}}," §7speed=",{"score":{"name":"hole.speed","objective":"board"}}," §7dz=",{"score":{"name":"hole.wall.dz","objective":"board"}}," §7time=",{"score":{"name":"hole.time","objective":"board"}},"s §7elapsed=",{"score":{"name":"hole.elapsed","objective":"board"}},"s"]
tellraw @s ["§6[洞洞墙调试] §7temp_active=",{"score":{"name":"hole.temp.active","objective":"board"}}," §7temp_left=",{"score":{"name":"hole.temp.left","objective":"board"}},"s §7temp_prev=",{"score":{"name":"hole.temp.prev","objective":"board"}}]
tellraw @s ["§6[洞洞墙调试] §7gen.mode=",{"score":{"name":"hole.gen.mode","objective":"board"}}," §7color=",{"score":{"name":"hole.wall.color","objective":"board"}}," §7wall.z(1/400)=",{"score":{"name":"hole.wall.z","objective":"board"}}," §7shape=",{"score":{"name":"hole.wall.shape","objective":"board"}}," §7last=",{"score":{"name":"hole.wall.last","objective":"board"}}," §7alive=",{"score":{"name":"hole.alive","objective":"board"}}," §7pcount=",{"score":{"name":"hole.pcount","objective":"board"}}," §7HUD速度=",{"nbt":"hud.speed","storage":"minecraft:hole","interpret":true,"color":"yellow"}]
execute if entity @s[tag=hole.life3] run tellraw @s ["§6[洞洞墙调试] §7你：剩余生命 3，保护剩余刻=",{"score":{"name":"@s","objective":"number"}}]
execute if entity @s[tag=hole.life2] run tellraw @s ["§6[洞洞墙调试] §7你：剩余生命 2，保护剩余刻=",{"score":{"name":"@s","objective":"number"}}]
execute if entity @s[tag=hole.life1] run tellraw @s ["§6[洞洞墙调试] §7你：剩余生命 1，保护剩余刻=",{"score":{"name":"@s","objective":"number"}}]
execute unless entity @s[tag=hole.life1] unless entity @s[tag=hole.life2] unless entity @s[tag=hole.life3] run tellraw @s ["§6[洞洞墙调试] §7你：剩余生命 0（已淘汰），保护剩余刻=",{"score":{"name":"@s","objective":"number"}}]
