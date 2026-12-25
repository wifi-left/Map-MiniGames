##
## 采蜜大作战：清理上一场并初始化本场（静态场地，不做 clone）
##
schedule clear minecraft:finder/reset
# 等待场地区块加载就绪
execute in minecraft:overworld unless loaded 120 -44 545 run schedule function minecraft:finder/reset 1s replace
execute in minecraft:overworld unless loaded 120 -44 545 run return 0
function minecraft:finder/collect/cleanup/world

# 统计本场参与者（保留 start 打上的 finder.play）；无人则中止
scoreboard players set finder.pcount board 0
execute as @a[tag=finder.play] run scoreboard players add finder.pcount board 1
execute if score finder.pcount board matches ..0 run return run function minecraft:finder/collect/abort

# 清理参与者残留标签、计分、物品与进度（保留 finder.play）
tag @a[tag=finder.play] remove finder.dead
tag @a[tag=finder.play] remove finder.clicker
tag @a[tag=finder.play] remove finder.click.ok
tag @a[tag=finder.play] remove finder.hit.atk
tag @a[tag=finder.play] remove finder.hit.vic
tag @a[tag=finder.play] remove finder.hit.choose
tag @a[tag=finder.play] remove finder.rank.cur
tag @a[tag=finder.play] remove finder.disp.done
tag @a[tag=finder.play] remove finder.disp.pick
scoreboard players set @a[tag=finder.play] finder.score 0
scoreboard players reset @a[tag=finder.play] finder.rank
scoreboard players reset @a[tag=finder.play] finder.respawn
advancement revoke @a only finder/collect/harvest_bottle
advancement revoke @a only finder/collect/harvest_shears
advancement revoke @a only finder/collect/bee_sting
advancement revoke @a only finder/collect/pvp_hit
advancement revoke @a only finder/collect/pvp_hurt
execute as @a[tag=finder.play] run clear @s
execute as @a[tag=finder.play] run effect clear @s
execute as @a[tag=finder.play] run function player:full_health

# 恢复场地蜂巢：按节点类型设置开局蜂蜜等级并重置补充计时
function minecraft:finder/collect/nodes/init_all

# 放置工具补给点与交付点交互实体
function minecraft:finder/collect/interact/place

# 参与者旁观并在起点等待准备倒计时；非参与者也移到旁观位
gamemode spectator @a[team=finder]
execute in minecraft:overworld run tp @a[team=finder,tag=finder.play] 120 -44 545 180 0
execute in minecraft:overworld run tp @a[team=finder,tag=!finder.play] 120 -20 545 180 90

# 初始化共享状态
scoreboard players operation finder.time tick = finder.prep board
scoreboard players set finder.state state 2
title @a[team=finder] title {"bold":true,"color":"yellow","text":"采蜜大作战"}
title @a[team=finder] subtitle {"color":"yellow","text":"准备中……"}
tellraw @a[tag=finder.play] ["\n ",{"bold":true,"color":"yellow","text":"采蜜大作战"},"§6：用玻璃瓶/剪刀对蜜源采蜜，回到交付点一次性交付计分！未烟熏采危险蜂巢会激怒蜜蜂，玩家之间也能互相攻击抢蜜。\n"]
