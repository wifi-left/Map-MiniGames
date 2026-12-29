##
## 打地鼠：每 tick 递减 16 个洞口的存活倒计时（40 刻 = 2 秒），归零自动消失
##
execute if score whack.slot.1.st board matches 1 run scoreboard players remove whack.slot.1.rev board 1
execute if score whack.slot.1.st board matches 1 if score whack.slot.1.rev board matches ..0 run scoreboard players set whack.tmp.slot board 1
execute if score whack.slot.1.st board matches 1 if score whack.slot.1.rev board matches ..0 run function minecraft:whack/slot/despawn
execute if score whack.slot.2.st board matches 1 run scoreboard players remove whack.slot.2.rev board 1
execute if score whack.slot.2.st board matches 1 if score whack.slot.2.rev board matches ..0 run scoreboard players set whack.tmp.slot board 2
execute if score whack.slot.2.st board matches 1 if score whack.slot.2.rev board matches ..0 run function minecraft:whack/slot/despawn
execute if score whack.slot.3.st board matches 1 run scoreboard players remove whack.slot.3.rev board 1
execute if score whack.slot.3.st board matches 1 if score whack.slot.3.rev board matches ..0 run scoreboard players set whack.tmp.slot board 3
execute if score whack.slot.3.st board matches 1 if score whack.slot.3.rev board matches ..0 run function minecraft:whack/slot/despawn
execute if score whack.slot.4.st board matches 1 run scoreboard players remove whack.slot.4.rev board 1
execute if score whack.slot.4.st board matches 1 if score whack.slot.4.rev board matches ..0 run scoreboard players set whack.tmp.slot board 4
execute if score whack.slot.4.st board matches 1 if score whack.slot.4.rev board matches ..0 run function minecraft:whack/slot/despawn
execute if score whack.slot.5.st board matches 1 run scoreboard players remove whack.slot.5.rev board 1
execute if score whack.slot.5.st board matches 1 if score whack.slot.5.rev board matches ..0 run scoreboard players set whack.tmp.slot board 5
execute if score whack.slot.5.st board matches 1 if score whack.slot.5.rev board matches ..0 run function minecraft:whack/slot/despawn
execute if score whack.slot.6.st board matches 1 run scoreboard players remove whack.slot.6.rev board 1
execute if score whack.slot.6.st board matches 1 if score whack.slot.6.rev board matches ..0 run scoreboard players set whack.tmp.slot board 6
execute if score whack.slot.6.st board matches 1 if score whack.slot.6.rev board matches ..0 run function minecraft:whack/slot/despawn
execute if score whack.slot.7.st board matches 1 run scoreboard players remove whack.slot.7.rev board 1
execute if score whack.slot.7.st board matches 1 if score whack.slot.7.rev board matches ..0 run scoreboard players set whack.tmp.slot board 7
execute if score whack.slot.7.st board matches 1 if score whack.slot.7.rev board matches ..0 run function minecraft:whack/slot/despawn
execute if score whack.slot.8.st board matches 1 run scoreboard players remove whack.slot.8.rev board 1
execute if score whack.slot.8.st board matches 1 if score whack.slot.8.rev board matches ..0 run scoreboard players set whack.tmp.slot board 8
execute if score whack.slot.8.st board matches 1 if score whack.slot.8.rev board matches ..0 run function minecraft:whack/slot/despawn
execute if score whack.slot.9.st board matches 1 run scoreboard players remove whack.slot.9.rev board 1
execute if score whack.slot.9.st board matches 1 if score whack.slot.9.rev board matches ..0 run scoreboard players set whack.tmp.slot board 9
execute if score whack.slot.9.st board matches 1 if score whack.slot.9.rev board matches ..0 run function minecraft:whack/slot/despawn
execute if score whack.slot.10.st board matches 1 run scoreboard players remove whack.slot.10.rev board 1
execute if score whack.slot.10.st board matches 1 if score whack.slot.10.rev board matches ..0 run scoreboard players set whack.tmp.slot board 10
execute if score whack.slot.10.st board matches 1 if score whack.slot.10.rev board matches ..0 run function minecraft:whack/slot/despawn
execute if score whack.slot.11.st board matches 1 run scoreboard players remove whack.slot.11.rev board 1
execute if score whack.slot.11.st board matches 1 if score whack.slot.11.rev board matches ..0 run scoreboard players set whack.tmp.slot board 11
execute if score whack.slot.11.st board matches 1 if score whack.slot.11.rev board matches ..0 run function minecraft:whack/slot/despawn
execute if score whack.slot.12.st board matches 1 run scoreboard players remove whack.slot.12.rev board 1
execute if score whack.slot.12.st board matches 1 if score whack.slot.12.rev board matches ..0 run scoreboard players set whack.tmp.slot board 12
execute if score whack.slot.12.st board matches 1 if score whack.slot.12.rev board matches ..0 run function minecraft:whack/slot/despawn
execute if score whack.slot.13.st board matches 1 run scoreboard players remove whack.slot.13.rev board 1
execute if score whack.slot.13.st board matches 1 if score whack.slot.13.rev board matches ..0 run scoreboard players set whack.tmp.slot board 13
execute if score whack.slot.13.st board matches 1 if score whack.slot.13.rev board matches ..0 run function minecraft:whack/slot/despawn
execute if score whack.slot.14.st board matches 1 run scoreboard players remove whack.slot.14.rev board 1
execute if score whack.slot.14.st board matches 1 if score whack.slot.14.rev board matches ..0 run scoreboard players set whack.tmp.slot board 14
execute if score whack.slot.14.st board matches 1 if score whack.slot.14.rev board matches ..0 run function minecraft:whack/slot/despawn
execute if score whack.slot.15.st board matches 1 run scoreboard players remove whack.slot.15.rev board 1
execute if score whack.slot.15.st board matches 1 if score whack.slot.15.rev board matches ..0 run scoreboard players set whack.tmp.slot board 15
execute if score whack.slot.15.st board matches 1 if score whack.slot.15.rev board matches ..0 run function minecraft:whack/slot/despawn
execute if score whack.slot.16.st board matches 1 run scoreboard players remove whack.slot.16.rev board 1
execute if score whack.slot.16.st board matches 1 if score whack.slot.16.rev board matches ..0 run scoreboard players set whack.tmp.slot board 16
execute if score whack.slot.16.st board matches 1 if score whack.slot.16.rev board matches ..0 run function minecraft:whack/slot/despawn
