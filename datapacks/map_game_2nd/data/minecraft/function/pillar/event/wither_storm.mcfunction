# 事件⑬：凋零风暴（在场地中心召唤凋零，数量 = 存活玩家/4，最少1只最多3只）
scoreboard players set pillar.event.tmp board 0
execute as @a[team=pillar,gamemode=survival] run scoreboard players add pillar.event.tmp board 1
scoreboard players set c4 temp 4
scoreboard players operation pillar.event.tmp board /= c4 temp
execute if score pillar.event.tmp board matches ..0 run scoreboard players set pillar.event.tmp board 1
execute if score pillar.event.tmp board matches 4.. run scoreboard players set pillar.event.tmp board 3

title @a[team=pillar] subtitle ["\u00a7f凋零风暴"]
tellraw @a[team=pillar] ["\u00a76[随机事件] \u00a78§l凋零风暴！\u00a7f场地中心将召唤 ",{score:{name:"pillar.event.tmp",objective:"board"},color:red}," 只凋零。"]
execute as @a[team=pillar] at @s run playsound minecraft:entity.wither.spawn master @s ~ ~ ~ 1 1 1

scoreboard players set pillar.event.idx board 0
function minecraft:pillar/event/wither_storm/loop
