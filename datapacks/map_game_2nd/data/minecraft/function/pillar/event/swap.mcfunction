# 事件⑤：两两交换位置（存活玩家随机两两配对互换位置，奇数一人原地）
title @a[team=pillar] subtitle ["\u00a7f位置交换"]
tellraw @a[team=pillar] ["\u00a76[随机事件] \u00a7b位置交换！\u00a7f存活玩家将随机两两互换位置。"]
execute as @a[team=pillar] at @s run playsound minecraft:entity.enderman.teleport master @s ~ ~ ~ 1 1 1

tag @a[team=pillar] remove pillar.swap.pending
tag @a[team=pillar] remove pillar.swap.a
tag @a[team=pillar] remove pillar.swap.b
tag @a[team=pillar,gamemode=survival] add pillar.swap.pending
function minecraft:pillar/event/swap/loop
tag @a[team=pillar] remove pillar.swap.pending
tag @a[team=pillar] remove pillar.swap.a
tag @a[team=pillar] remove pillar.swap.b
kill @e[type=marker,tag=pillar.swap.tmp]
