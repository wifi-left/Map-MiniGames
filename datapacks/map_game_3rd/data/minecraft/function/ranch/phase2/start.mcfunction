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
execute in minecraft:overworld as @a[team=ranch.red] run function minecraft:ranch/tp/p2_red
execute in minecraft:overworld as @a[team=ranch.blue] run function minecraft:ranch/tp/p2_blue
# 阶段二玩家之间不可互伤
team modify ranch friendlyFire false
team modify ranch.red friendlyFire false
team modify ranch.blue friendlyFire false
execute as @a[team=ranch.red] run function minecraft:ranch/player/start_phase2
execute as @a[team=ranch.blue] run function minecraft:ranch/player/start_phase2
# 进行中加入的旁观者（ranch 等候队伍）移到阶段二旁观位置
execute in minecraft:overworld as @a[team=ranch,tag=!GLOBAL.SPEC,gamemode=spectator] run function minecraft:ranch/tp/spec2

## 释放全部捕获怪：移除抗性/冻结/无敌，保留队伍颜色与发光
execute as @e[tag=ranch.mob,tag=ranch.mob.caught] run function minecraft:ranch/phase2/release
execute in minecraft:overworld if entity @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.blue] run spreadplayers -546.0 555.0 0.5 3.0 under -55 false @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.blue]
execute in minecraft:overworld as @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.blue] at @s run tp @s ~ -62 ~
execute in minecraft:overworld if entity @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.red] run spreadplayers -516.0 555.0 0.5 3.0 under -55 false @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.red]
execute in minecraft:overworld as @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.red] at @s run tp @s ~ -62 ~

function minecraft:ranch/display/phase2
function minecraft:ranch/phase2/check_over
