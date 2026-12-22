advancement revoke @s from blaze/root
execute unless entity @s[team=blaze.team.a] unless entity @s[team=blaze.team.b] run return run tellraw @s ["\u00a7c你不应该能得到这个物品。"]
execute unless score blaze.state state matches 2..10 run return run tellraw @s ["\u00a7c当前阶段无法召唤苦力怕。"]
execute unless entity @s[gamemode=adventure] run return 0
execute at @s run summon creeper ~ ~ ~ {NoAI:1b,PersistenceRequired:1b,Tags:["dm.creeper","dm.new"]}
execute if entity @s[team=blaze.team.a] run tag @e[tag=dm.new,limit=1] add dm.team.a
execute if entity @s[team=blaze.team.b] run tag @e[tag=dm.new,limit=1] add dm.team.b
scoreboard players operation @e[tag=dm.new,limit=1] blaze.dm.owner = @s blaze.dm.uid
tag @e[tag=dm.new] remove dm.new
execute at @s run playsound entity.creeper.primed player @a[distance=..10] ~ ~ ~ 0.8 1.2 1
tellraw @s ["\u00a7a已召唤苦力怕。"]
