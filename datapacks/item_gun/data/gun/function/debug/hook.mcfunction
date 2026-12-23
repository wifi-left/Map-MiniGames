# 验证用命中钩子（宏参数来自 storage gun:hit params）
$tellraw @a[tag=gun.hit.attacker] [{text:"命中钩子已触发，伤害：$(damage)",color:"gold"}]
effect give @s glowing 5 0 true
particle minecraft:flame ~ ~1 ~ 0.2 0.2 0.2 0.01 8
return 1
