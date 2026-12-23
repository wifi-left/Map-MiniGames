# 释放一个队伍标记槽位；计数归零时清理该槽位的队友标签
execute if score #gun.slot temp matches 1 run scoreboard players remove #slot1 gun.slot 1
execute if score #gun.slot temp matches 2 run scoreboard players remove #slot2 gun.slot 1
execute if score #gun.slot temp matches 3 run scoreboard players remove #slot3 gun.slot 1
execute if score #gun.slot temp matches 4 run scoreboard players remove #slot4 gun.slot 1
execute if score #gun.slot temp matches 5 run scoreboard players remove #slot5 gun.slot 1
execute if score #gun.slot temp matches 6 run scoreboard players remove #slot6 gun.slot 1
execute if score #gun.slot temp matches 7 run scoreboard players remove #slot7 gun.slot 1
execute if score #gun.slot temp matches 8 run scoreboard players remove #slot8 gun.slot 1
execute if score #gun.slot temp matches 1 if score #slot1 gun.slot matches ..0 run scoreboard players set #slot1 gun.slot 0
execute if score #gun.slot temp matches 2 if score #slot2 gun.slot matches ..0 run scoreboard players set #slot2 gun.slot 0
execute if score #gun.slot temp matches 3 if score #slot3 gun.slot matches ..0 run scoreboard players set #slot3 gun.slot 0
execute if score #gun.slot temp matches 4 if score #slot4 gun.slot matches ..0 run scoreboard players set #slot4 gun.slot 0
execute if score #gun.slot temp matches 5 if score #slot5 gun.slot matches ..0 run scoreboard players set #slot5 gun.slot 0
execute if score #gun.slot temp matches 6 if score #slot6 gun.slot matches ..0 run scoreboard players set #slot6 gun.slot 0
execute if score #gun.slot temp matches 7 if score #slot7 gun.slot matches ..0 run scoreboard players set #slot7 gun.slot 0
execute if score #gun.slot temp matches 8 if score #slot8 gun.slot matches ..0 run scoreboard players set #slot8 gun.slot 0
execute if score #gun.slot temp matches 1 if score #slot1 gun.slot matches ..0 run tag @e[tag=gun.ally.1] remove gun.ally.1
execute if score #gun.slot temp matches 2 if score #slot2 gun.slot matches ..0 run tag @e[tag=gun.ally.2] remove gun.ally.2
execute if score #gun.slot temp matches 3 if score #slot3 gun.slot matches ..0 run tag @e[tag=gun.ally.3] remove gun.ally.3
execute if score #gun.slot temp matches 4 if score #slot4 gun.slot matches ..0 run tag @e[tag=gun.ally.4] remove gun.ally.4
execute if score #gun.slot temp matches 5 if score #slot5 gun.slot matches ..0 run tag @e[tag=gun.ally.5] remove gun.ally.5
execute if score #gun.slot temp matches 6 if score #slot6 gun.slot matches ..0 run tag @e[tag=gun.ally.6] remove gun.ally.6
execute if score #gun.slot temp matches 7 if score #slot7 gun.slot matches ..0 run tag @e[tag=gun.ally.7] remove gun.ally.7
execute if score #gun.slot temp matches 8 if score #slot8 gun.slot matches ..0 run tag @e[tag=gun.ally.8] remove gun.ally.8
