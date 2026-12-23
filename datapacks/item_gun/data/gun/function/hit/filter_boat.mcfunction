# 船战目标过滤档：只命中对方队伍拥有的 btw.boat 船只
# #gun.team = 1（A 队发射）时只接受 B 队船主的船；= 2（B 队发射）时只接受 A 队船主的船
execute unless entity @s[tag=btw.boat] run return fail
scoreboard players set #gun.bt temp 0
execute store result score #gun.bt temp run scoreboard players get @s park.uuid
execute if score #gun.bt temp matches ..0 run return fail
scoreboard players set #gun.bt.match temp 0
execute if score #gun.team temp matches 1 as @a[team=btw.play.b,gamemode=adventure] if score @s park.uuid = #gun.bt temp run scoreboard players set #gun.bt.match temp 1
execute if score #gun.team temp matches 2 as @a[team=btw.play.a,gamemode=adventure] if score @s park.uuid = #gun.bt temp run scoreboard players set #gun.bt.match temp 1
execute unless score #gun.bt.match temp matches 1 run return fail
tag @s add gun.ok
return 1
