# 每回合每位玩家最多放置 2 个减速陷阱
execute if score @s blaze.pt matches 2.. run return run tellraw @s ["\u00a7c本回合减速陷阱放置数量已达上限！"]
setblock ~ ~ ~ cobweb
execute if entity @s[team=blaze.team.a] run summon marker ~0.5 ~0.5 ~0.5 {Tags:["blaze.place","blaze.place.trap","blaze.place.a","blaze.place.new"]}
execute if entity @s[team=blaze.team.b] run summon marker ~0.5 ~0.5 ~0.5 {Tags:["blaze.place","blaze.place.trap","blaze.place.b","blaze.place.new"]}
# marker 记录放置者编号，便于玩家离场/掉线后按归属清理
execute in killerworld run scoreboard players operation @e[type=marker,tag=blaze.place.new,limit=1] blaze.dm.owner = @s blaze.dm.uid
execute in killerworld run tag @e[type=marker,tag=blaze.place.new] remove blaze.place.new
scoreboard players add @s blaze.pt 1
tag @s add blaze.place.ok
playsound block.slime_block.place player @s ~ ~ ~ 1 1 1
tellraw @s ["\u00a7a已放置减速陷阱。"]
