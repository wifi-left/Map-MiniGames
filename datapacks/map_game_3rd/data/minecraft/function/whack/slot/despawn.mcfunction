##
## 打地鼠：清除 whack.tmp.slot 指定洞口（1..16）的目标实体与状态
##
execute in minecraft:overworld if score whack.tmp.slot board matches 1 run kill @e[type=interaction,tag=whack.target,tag=whack.slot.1]
execute in minecraft:overworld if score whack.tmp.slot board matches 1 run kill @e[type=item_display,tag=whack.disp,tag=whack.slot.1]
execute if score whack.tmp.slot board matches 1 if score whack.slot.1.st board matches 1 run scoreboard players remove whack.active board 1
execute if score whack.tmp.slot board matches 1 run scoreboard players set whack.slot.1.st board 0
execute if score whack.tmp.slot board matches 1 run scoreboard players set whack.slot.1.rev board 0
execute in minecraft:overworld if score whack.tmp.slot board matches 2 run kill @e[type=interaction,tag=whack.target,tag=whack.slot.2]
execute in minecraft:overworld if score whack.tmp.slot board matches 2 run kill @e[type=item_display,tag=whack.disp,tag=whack.slot.2]
execute if score whack.tmp.slot board matches 2 if score whack.slot.2.st board matches 1 run scoreboard players remove whack.active board 1
execute if score whack.tmp.slot board matches 2 run scoreboard players set whack.slot.2.st board 0
execute if score whack.tmp.slot board matches 2 run scoreboard players set whack.slot.2.rev board 0
execute in minecraft:overworld if score whack.tmp.slot board matches 3 run kill @e[type=interaction,tag=whack.target,tag=whack.slot.3]
execute in minecraft:overworld if score whack.tmp.slot board matches 3 run kill @e[type=item_display,tag=whack.disp,tag=whack.slot.3]
execute if score whack.tmp.slot board matches 3 if score whack.slot.3.st board matches 1 run scoreboard players remove whack.active board 1
execute if score whack.tmp.slot board matches 3 run scoreboard players set whack.slot.3.st board 0
execute if score whack.tmp.slot board matches 3 run scoreboard players set whack.slot.3.rev board 0
execute in minecraft:overworld if score whack.tmp.slot board matches 4 run kill @e[type=interaction,tag=whack.target,tag=whack.slot.4]
execute in minecraft:overworld if score whack.tmp.slot board matches 4 run kill @e[type=item_display,tag=whack.disp,tag=whack.slot.4]
execute if score whack.tmp.slot board matches 4 if score whack.slot.4.st board matches 1 run scoreboard players remove whack.active board 1
execute if score whack.tmp.slot board matches 4 run scoreboard players set whack.slot.4.st board 0
execute if score whack.tmp.slot board matches 4 run scoreboard players set whack.slot.4.rev board 0
execute in minecraft:overworld if score whack.tmp.slot board matches 5 run kill @e[type=interaction,tag=whack.target,tag=whack.slot.5]
execute in minecraft:overworld if score whack.tmp.slot board matches 5 run kill @e[type=item_display,tag=whack.disp,tag=whack.slot.5]
execute if score whack.tmp.slot board matches 5 if score whack.slot.5.st board matches 1 run scoreboard players remove whack.active board 1
execute if score whack.tmp.slot board matches 5 run scoreboard players set whack.slot.5.st board 0
execute if score whack.tmp.slot board matches 5 run scoreboard players set whack.slot.5.rev board 0
execute in minecraft:overworld if score whack.tmp.slot board matches 6 run kill @e[type=interaction,tag=whack.target,tag=whack.slot.6]
execute in minecraft:overworld if score whack.tmp.slot board matches 6 run kill @e[type=item_display,tag=whack.disp,tag=whack.slot.6]
execute if score whack.tmp.slot board matches 6 if score whack.slot.6.st board matches 1 run scoreboard players remove whack.active board 1
execute if score whack.tmp.slot board matches 6 run scoreboard players set whack.slot.6.st board 0
execute if score whack.tmp.slot board matches 6 run scoreboard players set whack.slot.6.rev board 0
execute in minecraft:overworld if score whack.tmp.slot board matches 7 run kill @e[type=interaction,tag=whack.target,tag=whack.slot.7]
execute in minecraft:overworld if score whack.tmp.slot board matches 7 run kill @e[type=item_display,tag=whack.disp,tag=whack.slot.7]
execute if score whack.tmp.slot board matches 7 if score whack.slot.7.st board matches 1 run scoreboard players remove whack.active board 1
execute if score whack.tmp.slot board matches 7 run scoreboard players set whack.slot.7.st board 0
execute if score whack.tmp.slot board matches 7 run scoreboard players set whack.slot.7.rev board 0
execute in minecraft:overworld if score whack.tmp.slot board matches 8 run kill @e[type=interaction,tag=whack.target,tag=whack.slot.8]
execute in minecraft:overworld if score whack.tmp.slot board matches 8 run kill @e[type=item_display,tag=whack.disp,tag=whack.slot.8]
execute if score whack.tmp.slot board matches 8 if score whack.slot.8.st board matches 1 run scoreboard players remove whack.active board 1
execute if score whack.tmp.slot board matches 8 run scoreboard players set whack.slot.8.st board 0
execute if score whack.tmp.slot board matches 8 run scoreboard players set whack.slot.8.rev board 0
execute in minecraft:overworld if score whack.tmp.slot board matches 9 run kill @e[type=interaction,tag=whack.target,tag=whack.slot.9]
execute in minecraft:overworld if score whack.tmp.slot board matches 9 run kill @e[type=item_display,tag=whack.disp,tag=whack.slot.9]
execute if score whack.tmp.slot board matches 9 if score whack.slot.9.st board matches 1 run scoreboard players remove whack.active board 1
execute if score whack.tmp.slot board matches 9 run scoreboard players set whack.slot.9.st board 0
execute if score whack.tmp.slot board matches 9 run scoreboard players set whack.slot.9.rev board 0
execute in minecraft:overworld if score whack.tmp.slot board matches 10 run kill @e[type=interaction,tag=whack.target,tag=whack.slot.10]
execute in minecraft:overworld if score whack.tmp.slot board matches 10 run kill @e[type=item_display,tag=whack.disp,tag=whack.slot.10]
execute if score whack.tmp.slot board matches 10 if score whack.slot.10.st board matches 1 run scoreboard players remove whack.active board 1
execute if score whack.tmp.slot board matches 10 run scoreboard players set whack.slot.10.st board 0
execute if score whack.tmp.slot board matches 10 run scoreboard players set whack.slot.10.rev board 0
execute in minecraft:overworld if score whack.tmp.slot board matches 11 run kill @e[type=interaction,tag=whack.target,tag=whack.slot.11]
execute in minecraft:overworld if score whack.tmp.slot board matches 11 run kill @e[type=item_display,tag=whack.disp,tag=whack.slot.11]
execute if score whack.tmp.slot board matches 11 if score whack.slot.11.st board matches 1 run scoreboard players remove whack.active board 1
execute if score whack.tmp.slot board matches 11 run scoreboard players set whack.slot.11.st board 0
execute if score whack.tmp.slot board matches 11 run scoreboard players set whack.slot.11.rev board 0
execute in minecraft:overworld if score whack.tmp.slot board matches 12 run kill @e[type=interaction,tag=whack.target,tag=whack.slot.12]
execute in minecraft:overworld if score whack.tmp.slot board matches 12 run kill @e[type=item_display,tag=whack.disp,tag=whack.slot.12]
execute if score whack.tmp.slot board matches 12 if score whack.slot.12.st board matches 1 run scoreboard players remove whack.active board 1
execute if score whack.tmp.slot board matches 12 run scoreboard players set whack.slot.12.st board 0
execute if score whack.tmp.slot board matches 12 run scoreboard players set whack.slot.12.rev board 0
execute in minecraft:overworld if score whack.tmp.slot board matches 13 run kill @e[type=interaction,tag=whack.target,tag=whack.slot.13]
execute in minecraft:overworld if score whack.tmp.slot board matches 13 run kill @e[type=item_display,tag=whack.disp,tag=whack.slot.13]
execute if score whack.tmp.slot board matches 13 if score whack.slot.13.st board matches 1 run scoreboard players remove whack.active board 1
execute if score whack.tmp.slot board matches 13 run scoreboard players set whack.slot.13.st board 0
execute if score whack.tmp.slot board matches 13 run scoreboard players set whack.slot.13.rev board 0
execute in minecraft:overworld if score whack.tmp.slot board matches 14 run kill @e[type=interaction,tag=whack.target,tag=whack.slot.14]
execute in minecraft:overworld if score whack.tmp.slot board matches 14 run kill @e[type=item_display,tag=whack.disp,tag=whack.slot.14]
execute if score whack.tmp.slot board matches 14 if score whack.slot.14.st board matches 1 run scoreboard players remove whack.active board 1
execute if score whack.tmp.slot board matches 14 run scoreboard players set whack.slot.14.st board 0
execute if score whack.tmp.slot board matches 14 run scoreboard players set whack.slot.14.rev board 0
execute in minecraft:overworld if score whack.tmp.slot board matches 15 run kill @e[type=interaction,tag=whack.target,tag=whack.slot.15]
execute in minecraft:overworld if score whack.tmp.slot board matches 15 run kill @e[type=item_display,tag=whack.disp,tag=whack.slot.15]
execute if score whack.tmp.slot board matches 15 if score whack.slot.15.st board matches 1 run scoreboard players remove whack.active board 1
execute if score whack.tmp.slot board matches 15 run scoreboard players set whack.slot.15.st board 0
execute if score whack.tmp.slot board matches 15 run scoreboard players set whack.slot.15.rev board 0
execute in minecraft:overworld if score whack.tmp.slot board matches 16 run kill @e[type=interaction,tag=whack.target,tag=whack.slot.16]
execute in minecraft:overworld if score whack.tmp.slot board matches 16 run kill @e[type=item_display,tag=whack.disp,tag=whack.slot.16]
execute if score whack.tmp.slot board matches 16 if score whack.slot.16.st board matches 1 run scoreboard players remove whack.active board 1
execute if score whack.tmp.slot board matches 16 run scoreboard players set whack.slot.16.st board 0
execute if score whack.tmp.slot board matches 16 run scoreboard players set whack.slot.16.rev board 0
