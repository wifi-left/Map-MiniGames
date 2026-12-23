# pve 魔法棒命中钩子：火属性（与基础相同，额外点燃 20 tick，沿用旧版 Fire:20s）
function zombieever/wand/hook/basic with storage gun:hit params
data merge entity @s {Fire:20s}
return 1
