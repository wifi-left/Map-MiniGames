##
## 节奏回响：人数不足，取消开局并回到等候区
##
scoreboard players set rhythm.state state 0
scoreboard players set rhythm.phase board 0
execute as @a[team=rhythm] run tellraw @s ["§c人数不足 1 人，节奏回响已取消。"]
function minecraft:rhythm/item/kill_drops
function minecraft:rhythm/item/clear_team
execute as @a[team=rhythm,gamemode=!creative] run function minecraft:rhythm/join
tag @a[team=rhythm] remove rhythm.alive
tag @a[team=rhythm] remove rhythm.out
tag @a[team=rhythm] remove rhythm.failed
tag @a[team=rhythm] remove rhythm.finished
tag @a[team=rhythm] remove rhythm.passed
tag @a[team=rhythm] remove rhythm.ranked
tag @a[team=rhythm] remove rhythm.rank.new
tag @a[team=rhythm] remove rhythm.ordered
scoreboard players reset @a[team=rhythm] rhythm.reached
scoreboard players reset @a[team=rhythm] rhythm.progress
scoreboard players reset @a[team=rhythm] rhythm.expect
scoreboard players reset @a[team=rhythm] rhythm.finish
scoreboard players reset @a[team=rhythm] rhythm.rank
scoreboard players reset @a[team=rhythm] rhythm.idx
data modify storage rhythm:state players set value []
data modify storage rhythm:state seq set value []
function minecraft:rhythm/clean_temp
function minecraft:rhythm/reset_board
execute in minecraft:overworld run forceload remove -456 332 -448 345
