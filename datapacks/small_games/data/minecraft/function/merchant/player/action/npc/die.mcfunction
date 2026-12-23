# 移除 NPC：简单烟雾粒子 + 音效，不做升起/降落过渡
execute at @s run particle minecraft:cloud ~ ~1 ~ 0.3 0.4 0.3 0.02 12 normal
execute at @s run playsound minecraft:entity.enderman.teleport player @a[tag=play.total] ~ ~ ~ 0.8 0.8 1
scoreboard players reset @s
kill @s
