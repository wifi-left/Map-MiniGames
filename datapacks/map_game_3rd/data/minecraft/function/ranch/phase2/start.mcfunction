##
## 兽圈争霸：阶段一结束 → 阶段二怪物对决
##
execute unless score ranch.state state matches 3 run return 0
scoreboard players set ranch.state state 4
scoreboard players set ranch.phase board 2
scoreboard players operation ranch.time board = ranch.p2.limit board
scoreboard players set ranch.provoke.t board 0

## 清理阶段一残余（未捕获怪物、兽圈区域掉落物与投射物）
function minecraft:ranch/cleanup/field_only
function minecraft:ranch/cleanup/arena_loose

## 玩家：传送到中央竞技场红蓝安全出生点，恢复冒险/满血，清理物品与临时状态
tag @a[tag=ranch.play] remove ranch.dead
tag @a[tag=ranch.play] remove ranch.protect
scoreboard players reset @a[tag=ranch.play] ranch.t
execute as @a[tag=ranch.play] run clear @s
execute as @a[tag=ranch.play] run effect clear @s
execute in minecraft:overworld as @a[tag=ranch.play,team=ranch.red] run function minecraft:ranch/tp/p2_red
execute in minecraft:overworld as @a[tag=ranch.play,team=ranch.blue] run function minecraft:ranch/tp/p2_blue
gamemode adventure @a[tag=ranch.play]
execute as @a[tag=ranch.play] run function player:full_health
execute as @a[tag=ranch.play] run function minecraft:ranch/items/give_peace_armor
effect give @a[tag=ranch.play] minecraft:resistance 2 25 true
# 阶段二玩家之间不可互伤
team modify ranch friendlyFire false
team modify ranch.red friendlyFire false
team modify ranch.blue friendlyFire false
# 进行中加入的旁观者移到阶段二旁观位置
execute in minecraft:overworld as @a[team=ranch,tag=!ranch.play,tag=!GLOBAL.SPEC,gamemode=spectator] run function minecraft:ranch/tp/spec2

## 释放全部捕获怪：移除抗性/冻结/无敌，保留队伍颜色与发光
execute as @e[tag=ranch.mob,tag=ranch.mob.caught] run function minecraft:ranch/phase2/release
execute in minecraft:overworld if entity @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.blue] run spreadplayers -546.0 555.0 0.5 3.0 under -55 false @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.blue]
execute in minecraft:overworld as @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.blue] at @s run tp @s ~ -62 ~
execute in minecraft:overworld if entity @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.red] run spreadplayers -516.0 555.0 0.5 3.0 under -55 false @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.red]
execute in minecraft:overworld as @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.red] at @s run tp @s ~ -62 ~

title @a[tag=ranch.play] title {text:"阶段二：怪物对决！",color:"gold",bold:true}
title @a[tag=ranch.play] subtitle {text:"双方捕获怪在竞技场决一胜负！",color:"yellow"}
tellraw @a[tag=ranch.play] ["\n§6[兽圈争霸] §e阶段一结束！\n§7捕获数：§c红 ",{"score":{"name":"ranch.captured.red","objective":"board"}}," §9蓝 ",{"score":{"name":"ranch.captured.blue","objective":"board"}},"\n§e阶段二开始，双方捕获怪将在竞技场对决！"]
execute as @a[tag=ranch.play] at @s run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 2 1
function minecraft:ranch/display/phase2
function minecraft:ranch/phase2/check_over
