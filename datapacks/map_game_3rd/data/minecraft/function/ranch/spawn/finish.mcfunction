##
## 兽圈争霸：新怪物初始化（随机装备、场地兼容、阶段一抗性 25）
##
tag @s remove ranch.mob.new
execute if entity @s[type=minecraft:zombie] run data merge entity @s {CanBreakDoors:0b}
execute if entity @s[type=minecraft:drowned] run data merge entity @s {CanBreakDoors:0b}
execute if entity @s[type=minecraft:husk] run data merge entity @s {CanBreakDoors:0b}
execute if entity @s[type=minecraft:zombie_villager] run data merge entity @s {CanBreakDoors:0b}
execute if entity @s[type=minecraft:frostbite] run data merge entity @s {CanBreakDoors:0b}
execute if entity @s[type=minecraft:vindicator] run data merge entity @s {CanBreakDoors:0b}
execute if entity @s[type=minecraft:skeleton] run loot replace entity @s weapon.mainhand loot ranch:equipment_ranged
execute if entity @s[type=minecraft:stray] run loot replace entity @s weapon.mainhand loot ranch:equipment_ranged
execute if entity @s[type=minecraft:bogged] run loot replace entity @s weapon.mainhand loot ranch:equipment_ranged
execute if entity @s[type=minecraft:parched] run loot replace entity @s weapon.mainhand loot ranch:equipment_ranged
execute if entity @s[type=minecraft:illusioner] run loot replace entity @s weapon.mainhand loot ranch:equipment_ranged
execute if entity @s[type=minecraft:pillager] run item replace entity @s weapon.mainhand with minecraft:crossbow
execute unless entity @s[type=minecraft:skeleton] unless entity @s[type=minecraft:stray] unless entity @s[type=minecraft:bogged] unless entity @s[type=minecraft:parched] unless entity @s[type=minecraft:illusioner] unless entity @s[type=minecraft:pillager] run loot replace entity @s weapon.mainhand loot ranch:equipment_melee
loot replace entity @s armor.head loot ranch:equipment_head
loot replace entity @s armor.chest loot ranch:equipment_chest
loot replace entity @s armor.legs loot ranch:equipment_legs
loot replace entity @s armor.feet loot ranch:equipment_feet
effect give @s minecraft:resistance infinite 25 true
effect clear @s minecraft:glowing
