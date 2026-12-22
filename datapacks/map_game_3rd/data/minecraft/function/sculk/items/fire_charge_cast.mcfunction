##
## 幽匿潜行：火焰弹沿视线寻找命中点（最远 8 格，不破坏方块）
##
kill @e[tag=sculk.fc.impact]
execute anchored eyes positioned ^ ^ ^1 unless entity @e[tag=sculk.fc.impact] unless block ~ ~ ~ #minecraft:replaceable run summon marker ~ ~ ~ {Tags:["sculk.fc.impact"]}
execute anchored eyes positioned ^ ^ ^2 unless entity @e[tag=sculk.fc.impact] unless block ~ ~ ~ #minecraft:replaceable run summon marker ~ ~ ~ {Tags:["sculk.fc.impact"]}
execute anchored eyes positioned ^ ^ ^3 unless entity @e[tag=sculk.fc.impact] unless block ~ ~ ~ #minecraft:replaceable run summon marker ~ ~ ~ {Tags:["sculk.fc.impact"]}
execute anchored eyes positioned ^ ^ ^4 unless entity @e[tag=sculk.fc.impact] unless block ~ ~ ~ #minecraft:replaceable run summon marker ~ ~ ~ {Tags:["sculk.fc.impact"]}
execute anchored eyes positioned ^ ^ ^5 unless entity @e[tag=sculk.fc.impact] unless block ~ ~ ~ #minecraft:replaceable run summon marker ~ ~ ~ {Tags:["sculk.fc.impact"]}
execute anchored eyes positioned ^ ^ ^6 unless entity @e[tag=sculk.fc.impact] unless block ~ ~ ~ #minecraft:replaceable run summon marker ~ ~ ~ {Tags:["sculk.fc.impact"]}
execute anchored eyes positioned ^ ^ ^7 unless entity @e[tag=sculk.fc.impact] unless block ~ ~ ~ #minecraft:replaceable run summon marker ~ ~ ~ {Tags:["sculk.fc.impact"]}
execute anchored eyes positioned ^ ^ ^8 unless entity @e[tag=sculk.fc.impact] unless block ~ ~ ~ #minecraft:replaceable run summon marker ~ ~ ~ {Tags:["sculk.fc.impact"]}
execute unless entity @e[tag=sculk.fc.impact] anchored eyes positioned ^ ^ ^8 run summon marker ~ ~ ~ {Tags:["sculk.fc.impact"]}
execute at @e[tag=sculk.fc.impact,limit=1] run function minecraft:sculk/items/fire_charge_burst
kill @e[tag=sculk.fc.impact]
