##
## 采蜜大作战：清理上一场并初始化本场（静态场地，不做 clone）
##
schedule clear minecraft:finder/reset
# 等待场地区块加载就绪
execute in minecraft:overworld unless loaded 120 -44 545 run schedule function minecraft:finder/reset 1s replace
execute in minecraft:overworld unless loaded 120 -44 545 run return 0
function minecraft:finder/collect/cleanup/world

# 统计本场参与者（start 已为参与者初始化 finder.score，等待旁观者无此计分项）；无人则中止
scoreboard players set finder.pcount board 0
execute as @a[team=finder,scores={finder.score=-2147483648..}] run scoreboard players add finder.pcount board 1
execute if score finder.pcount board matches ..0 run return run function minecraft:finder/collect/abort

# 清理参与者残留标签、计分、物品与进度（保留用于标识参与者的 finder.score 计分项）
tag @a[team=finder,scores={finder.score=-2147483648..}] remove finder.dead
tag @a[team=finder,scores={finder.score=-2147483648..}] remove finder.clicker
tag @a[team=finder,scores={finder.score=-2147483648..}] remove finder.click.ok
tag @a[team=finder,scores={finder.score=-2147483648..}] remove finder.hit.atk
tag @a[team=finder,scores={finder.score=-2147483648..}] remove finder.hit.vic
tag @a[team=finder,scores={finder.score=-2147483648..}] remove finder.hit.choose
tag @a[team=finder,scores={finder.score=-2147483648..}] remove finder.rank.cur
tag @a[team=finder,scores={finder.score=-2147483648..}] remove finder.disp.done
tag @a[team=finder,scores={finder.score=-2147483648..}] remove finder.disp.pick
scoreboard players set @a[team=finder,scores={finder.score=-2147483648..}] finder.score 0
scoreboard players reset @a[team=finder,scores={finder.score=-2147483648..}] finder.rank
scoreboard players reset @a[team=finder,scores={finder.score=-2147483648..}] finder.respawn
advancement revoke @a[team=finder,scores={finder.score=-2147483648..}] only finder/collect/harvest_bottle
advancement revoke @a[team=finder,scores={finder.score=-2147483648..}] only finder/collect/harvest_shears
advancement revoke @a[team=finder,scores={finder.score=-2147483648..}] only finder/collect/bee_sting
advancement revoke @a[team=finder,scores={finder.score=-2147483648..}] only finder/collect/pvp_hit
advancement revoke @a[team=finder,scores={finder.score=-2147483648..}] only finder/collect/pvp_hurt
execute as @a[team=finder,scores={finder.score=-2147483648..}] run clear @s
execute as @a[team=finder,scores={finder.score=-2147483648..}] run effect clear @s
execute as @a[team=finder,scores={finder.score=-2147483648..}] run function player:full_health

# 恢复场地蜂巢：按节点类型设置开局蜂蜜等级并重置补充计时
function minecraft:finder/collect/nodes/init_all

# 放置工具补给点与交付点交互实体
function minecraft:finder/collect/interact/place

# 参与者旁观并在起点等待准备倒计时；等待旁观者移到旁观位
gamemode spectator @a[team=finder]
# 先统一移到旁观位，再把本场参与者移回起点（不使用长期占位标签）
execute in minecraft:overworld run tp @a[team=finder] 120 -20 545 180 90
execute in minecraft:overworld run tp @a[team=finder,scores={finder.score=-2147483648..}] 120 -44 545 180 0

# 初始化共享状态
scoreboard players operation finder.time tick = finder.prep board
scoreboard players set finder.state state 2
title @a[team=finder] title {"bold":true,"color":"yellow","text":"采蜜大作战"}
title @a[team=finder] subtitle {"color":"yellow","text":"准备中……"}
tellraw @a[team=finder,scores={finder.score=-2147483648..}] ["\n ",{"bold":true,"color":"yellow","text":"采蜜大作战"},"§6：用玻璃瓶/剪刀对蜜源采蜜，回到交付点一次性交付计分！未烟熏采危险蜂巢会激怒蜜蜂，玩家之间也能互相攻击抢蜜。\n"]
