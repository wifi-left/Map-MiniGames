## 阳光守卫战调试：清除全部僵尸与装置（保留核心/塔位/召唤区）
execute in minecraft:overworld run kill @e[tag=sunward.zombie]
execute in minecraft:overworld run kill @e[tag=sunward.device]
execute in minecraft:overworld run kill @e[tag=sunward.device.disp]
execute in minecraft:overworld run kill @e[tag=sunward.device.txt]
scoreboard players set sunward.zcount board 0
tellraw @s ["§a[调试] 已清除全部僵尸与装置。"]
