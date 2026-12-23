# 宏参数：$(team) 枪手队伍名；按槽位复用或分配队伍标记，并在低频发射时给队友打标签
$execute if entity @e[tag=gun.ally.1,team=$(team)] run scoreboard players set #alloc gun.slot 1
$execute if score #alloc gun.slot matches 0 if entity @e[tag=gun.ally.2,team=$(team)] run scoreboard players set #alloc gun.slot 2
$execute if score #alloc gun.slot matches 0 if entity @e[tag=gun.ally.3,team=$(team)] run scoreboard players set #alloc gun.slot 3
$execute if score #alloc gun.slot matches 0 if entity @e[tag=gun.ally.4,team=$(team)] run scoreboard players set #alloc gun.slot 4
$execute if score #alloc gun.slot matches 0 if entity @e[tag=gun.ally.5,team=$(team)] run scoreboard players set #alloc gun.slot 5
$execute if score #alloc gun.slot matches 0 if entity @e[tag=gun.ally.6,team=$(team)] run scoreboard players set #alloc gun.slot 6
$execute if score #alloc gun.slot matches 0 if entity @e[tag=gun.ally.7,team=$(team)] run scoreboard players set #alloc gun.slot 7
$execute if score #alloc gun.slot matches 0 if entity @e[tag=gun.ally.8,team=$(team)] run scoreboard players set #alloc gun.slot 8
execute if score #alloc gun.slot matches 0 unless entity @e[tag=gun.ally.1] run scoreboard players set #alloc gun.slot 1
execute if score #alloc gun.slot matches 0 unless entity @e[tag=gun.ally.2] run scoreboard players set #alloc gun.slot 2
execute if score #alloc gun.slot matches 0 unless entity @e[tag=gun.ally.3] run scoreboard players set #alloc gun.slot 3
execute if score #alloc gun.slot matches 0 unless entity @e[tag=gun.ally.4] run scoreboard players set #alloc gun.slot 4
execute if score #alloc gun.slot matches 0 unless entity @e[tag=gun.ally.5] run scoreboard players set #alloc gun.slot 5
execute if score #alloc gun.slot matches 0 unless entity @e[tag=gun.ally.6] run scoreboard players set #alloc gun.slot 6
execute if score #alloc gun.slot matches 0 unless entity @e[tag=gun.ally.7] run scoreboard players set #alloc gun.slot 7
execute if score #alloc gun.slot matches 0 unless entity @e[tag=gun.ally.8] run scoreboard players set #alloc gun.slot 8
$execute if score #alloc gun.slot matches 1 run tag @e[team=$(team)] add gun.ally.1
$execute if score #alloc gun.slot matches 2 run tag @e[team=$(team)] add gun.ally.2
$execute if score #alloc gun.slot matches 3 run tag @e[team=$(team)] add gun.ally.3
$execute if score #alloc gun.slot matches 4 run tag @e[team=$(team)] add gun.ally.4
$execute if score #alloc gun.slot matches 5 run tag @e[team=$(team)] add gun.ally.5
$execute if score #alloc gun.slot matches 6 run tag @e[team=$(team)] add gun.ally.6
$execute if score #alloc gun.slot matches 7 run tag @e[team=$(team)] add gun.ally.7
$execute if score #alloc gun.slot matches 8 run tag @e[team=$(team)] add gun.ally.8
