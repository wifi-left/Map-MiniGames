# 调试：对最近的 btw.boat 手动触发船炮命中钩子（验证扣分/金币/提示，按所在队伍确定归属）
execute unless entity @e[tag=btw.boat,limit=1,sort=nearest,distance=..16] run return run tellraw @s ["§c[船炮调试] 16 格内没有可命中的船（btw.boat）。"]
data modify storage gun:hit params set value {damage:1,team_id:1,shooter_id:0,profile:"line",basic_damage:0b,feedback:0b,hit_hook:"minecraft:boatwars/gun/hit"}
execute if entity @s[team=btw.play.b] run data modify storage gun:hit params.team_id set value 2
scoreboard players set #bw.gun.sid board 0
execute store result score #bw.gun.sid board run scoreboard players get @s park.uuid
execute store result storage gun:hit params.shooter_id int 1 run scoreboard players get #bw.gun.sid board
execute as @e[tag=btw.boat,limit=1,sort=nearest,distance=..16] at @s run function boatwars/gun/hit with storage gun:hit params
tellraw @s ["§a[船炮调试] 已对最近的船触发一次命中钩子。"]
return 1
