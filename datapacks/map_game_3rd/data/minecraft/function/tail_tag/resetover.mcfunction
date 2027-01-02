##
## 抢尾巴：准备结束，正式开始（分配颜色、全员发尾、分散出生、启动计时）
##
execute unless score tail_tag.state state matches 2 run return 0
execute unless entity @a[team=tail_tag] run return run function minecraft:tail_tag/over/over

scoreboard players set tail_tag.state state 3
scoreboard players operation tail_tag.time board = tail_tag.limit board
scoreboard players set tail_tag.next_color board 1
# 同队混战需要互击触发进度，对局中临时开启友伤；生命伤害由抗性 25 抵消
team modify tail_tag friendlyFire true
team modify tail_tag collisionRule never

# 清理临时状态
tag @a[team=tail_tag] remove tail_tag.prot
tag @a[team=tail_tag] remove tail_tag.hit.atk
tag @a[team=tail_tag] remove tail_tag.hit.vic
tag @a[team=tail_tag] remove tail_tag.hit.choose
tag @a[team=tail_tag] remove tail_tag.tmp.atk
scoreboard players reset @a[team=tail_tag] board

# 分配颜色（1..16 循环，存于 state 计分项）
execute as @a[team=tail_tag] run function minecraft:tail_tag/color/assign

# 全员开局持有 1 条尾巴
tag @a[team=tail_tag] add tail_tag.has

gamemode adventure @a[team=tail_tag]
execute in minecraft:overworld as @a[team=tail_tag] run spreadplayers 27 -314 0 20 under 25 false @s
execute in minecraft:overworld as @a[team=tail_tag] at @s run rotate @s facing 27 8 -314

title @a[team=tail_tag] title {"bold":true,"color":"aqua","text":"抢尾巴"}
title @a[team=tail_tag] subtitle {"color":"yellow","text":"开始！抢夺他人的尾巴！"}
tellraw @a[team=tail_tag] ["§e游戏开始！§b左键攻击持尾玩家即可抢走尾巴，持尾每秒 +1 分！"]
execute as @a[team=tail_tag] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1.2 1
