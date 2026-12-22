advancement revoke @s from blaze/root
execute unless entity @s[team=blaze.team.a] unless entity @s[team=blaze.team.b] run return run tellraw @s ["\u00a7c你不应该能得到这个物品。"]
execute if score blaze.special state matches 3 run return run function minecraft:blaze/dm/item/fire_charge
kill @e[tag=blaze.fc.impact]
# 沿视线方向逐步检测方块与敌方玩家作为命中点（最远 8 格）
execute anchored eyes positioned ^ ^ ^1 unless entity @e[tag=blaze.fc.impact] unless block ~ ~ ~ #minecraft:replaceable run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute if entity @s[team=blaze.team.a] anchored eyes positioned ^ ^ ^1 unless entity @e[tag=blaze.fc.impact] if entity @a[team=blaze.team.b,distance=..1.2,gamemode=adventure] run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute if entity @s[team=blaze.team.b] anchored eyes positioned ^ ^ ^1 unless entity @e[tag=blaze.fc.impact] if entity @a[team=blaze.team.a,distance=..1.2,gamemode=adventure] run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute anchored eyes positioned ^ ^ ^2 unless entity @e[tag=blaze.fc.impact] unless block ~ ~ ~ #minecraft:replaceable run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute if entity @s[team=blaze.team.a] anchored eyes positioned ^ ^ ^2 unless entity @e[tag=blaze.fc.impact] if entity @a[team=blaze.team.b,distance=..1.2,gamemode=adventure] run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute if entity @s[team=blaze.team.b] anchored eyes positioned ^ ^ ^2 unless entity @e[tag=blaze.fc.impact] if entity @a[team=blaze.team.a,distance=..1.2,gamemode=adventure] run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute anchored eyes positioned ^ ^ ^3 unless entity @e[tag=blaze.fc.impact] unless block ~ ~ ~ #minecraft:replaceable run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute if entity @s[team=blaze.team.a] anchored eyes positioned ^ ^ ^3 unless entity @e[tag=blaze.fc.impact] if entity @a[team=blaze.team.b,distance=..1.2,gamemode=adventure] run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute if entity @s[team=blaze.team.b] anchored eyes positioned ^ ^ ^3 unless entity @e[tag=blaze.fc.impact] if entity @a[team=blaze.team.a,distance=..1.2,gamemode=adventure] run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute anchored eyes positioned ^ ^ ^4 unless entity @e[tag=blaze.fc.impact] unless block ~ ~ ~ #minecraft:replaceable run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute if entity @s[team=blaze.team.a] anchored eyes positioned ^ ^ ^4 unless entity @e[tag=blaze.fc.impact] if entity @a[team=blaze.team.b,distance=..1.2,gamemode=adventure] run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute if entity @s[team=blaze.team.b] anchored eyes positioned ^ ^ ^4 unless entity @e[tag=blaze.fc.impact] if entity @a[team=blaze.team.a,distance=..1.2,gamemode=adventure] run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute anchored eyes positioned ^ ^ ^5 unless entity @e[tag=blaze.fc.impact] unless block ~ ~ ~ #minecraft:replaceable run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute if entity @s[team=blaze.team.a] anchored eyes positioned ^ ^ ^5 unless entity @e[tag=blaze.fc.impact] if entity @a[team=blaze.team.b,distance=..1.2,gamemode=adventure] run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute if entity @s[team=blaze.team.b] anchored eyes positioned ^ ^ ^5 unless entity @e[tag=blaze.fc.impact] if entity @a[team=blaze.team.a,distance=..1.2,gamemode=adventure] run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute anchored eyes positioned ^ ^ ^6 unless entity @e[tag=blaze.fc.impact] unless block ~ ~ ~ #minecraft:replaceable run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute if entity @s[team=blaze.team.a] anchored eyes positioned ^ ^ ^6 unless entity @e[tag=blaze.fc.impact] if entity @a[team=blaze.team.b,distance=..1.2,gamemode=adventure] run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute if entity @s[team=blaze.team.b] anchored eyes positioned ^ ^ ^6 unless entity @e[tag=blaze.fc.impact] if entity @a[team=blaze.team.a,distance=..1.2,gamemode=adventure] run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute anchored eyes positioned ^ ^ ^7 unless entity @e[tag=blaze.fc.impact] unless block ~ ~ ~ #minecraft:replaceable run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute if entity @s[team=blaze.team.a] anchored eyes positioned ^ ^ ^7 unless entity @e[tag=blaze.fc.impact] if entity @a[team=blaze.team.b,distance=..1.2,gamemode=adventure] run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute if entity @s[team=blaze.team.b] anchored eyes positioned ^ ^ ^7 unless entity @e[tag=blaze.fc.impact] if entity @a[team=blaze.team.a,distance=..1.2,gamemode=adventure] run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute anchored eyes positioned ^ ^ ^8 unless entity @e[tag=blaze.fc.impact] unless block ~ ~ ~ #minecraft:replaceable run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute if entity @s[team=blaze.team.a] anchored eyes positioned ^ ^ ^8 unless entity @e[tag=blaze.fc.impact] if entity @a[team=blaze.team.b,distance=..1.2,gamemode=adventure] run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute if entity @s[team=blaze.team.b] anchored eyes positioned ^ ^ ^8 unless entity @e[tag=blaze.fc.impact] if entity @a[team=blaze.team.a,distance=..1.2,gamemode=adventure] run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute unless entity @e[tag=blaze.fc.impact] anchored eyes positioned ^ ^ ^8 run summon marker ~ ~ ~ {Tags:["blaze.fc.impact"]}
execute at @e[tag=blaze.fc.impact,limit=1] run function minecraft:blaze/item_effect/fire_charge_burst
kill @e[tag=blaze.fc.impact]
