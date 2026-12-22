##
## 节奏回响：人数不足，取消开局并回到等候区
##
scoreboard players set rhythm.state state 0
scoreboard players set rhythm.phase board 0
execute as @a[tag=rhythm.play] run tellraw @s ["§c人数不足 1 人，节奏回响已取消。"]
function minecraft:rhythm/item/kill_drops
function minecraft:rhythm/item/clear_team
execute as @a[team=rhythm,gamemode=!creative] run function minecraft:rhythm/join
tag @a remove rhythm.play
tag @a remove rhythm.alive
tag @a remove rhythm.out
tag @a remove rhythm.failed
tag @a remove rhythm.finished
tag @a remove rhythm.passed
tag @a remove rhythm.ranked
tag @a remove rhythm.rank.new
tag @a remove rhythm.ordered
scoreboard players reset @a rhythm.reached
scoreboard players reset @a rhythm.progress
scoreboard players reset @a rhythm.expect
scoreboard players reset @a rhythm.finish
scoreboard players reset @a rhythm.rank
scoreboard players reset @a rhythm.idx
data modify storage rhythm:state players set value []
data modify storage rhythm:state seq set value []
function minecraft:rhythm/clean_temp
function minecraft:rhythm/reset_board
execute in minecraft:overworld run forceload remove -456 332 -448 345
