##
## 抢尾巴：准备结束，正式开始（分配颜色、全员发尾、分散出生、启动计时）
##
execute unless score tail_tag.state state matches 2 run return 0
execute unless entity @a[tag=tail_tag.play] run return run function minecraft:tail_tag/over/over

scoreboard players set tail_tag.state state 3
scoreboard players operation tail_tag.time board = tail_tag.limit board
scoreboard players set tail_tag.next_color board 1
# 同队混战需要互击触发进度，对局中临时开启友伤；生命伤害由抗性 25 抵消
team modify tail_tag friendlyFire true
team modify tail_tag collisionRule never

# 清理临时状态
tag @a[tag=tail_tag.play] remove tail_tag.prot
tag @a[tag=tail_tag.play] remove tail_tag.hit.atk
tag @a[tag=tail_tag.play] remove tail_tag.hit.vic
tag @a[tag=tail_tag.play] remove tail_tag.hit.choose
tag @a[tag=tail_tag.play] remove tail_tag.tmp.atk
scoreboard players reset @a[tag=tail_tag.play] board

# 分配颜色（1..16 循环，存于 state 计分项）
execute as @a[tag=tail_tag.play] run function minecraft:tail_tag/color/assign

# 全员开局持有 1 条尾巴
tag @a[tag=tail_tag.play] add tail_tag.has

gamemode adventure @a[tag=tail_tag.play]
execute in minecraft:overworld as @a[tag=tail_tag.play] run spreadplayers 27 -314 0 20 under 25 false @s
execute in minecraft:overworld as @a[tag=tail_tag.play] at @s run rotate @s facing 27 8 -314

title @a[team=tail_tag] title {"bold":true,"color":"aqua","text":"抢尾巴"}
title @a[tag=tail_tag.play] subtitle {"color":"yellow","text":"开始！抢夺他人的尾巴！"}
tellraw @a[tag=tail_tag.play] ["§e游戏开始！§b左键攻击持尾玩家即可抢走尾巴，持尾每秒 +1 分！"]
execute as @a[tag=tail_tag.play] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1.2 1
