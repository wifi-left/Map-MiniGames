# 将目标球吸附到距离当前位置最近的固定点并清空速度
execute store result score bowl.snap.x temp run data get entity @s Pos[0] 100
execute store result score bowl.snap.z temp run data get entity @s Pos[2] 100
scoreboard players set bowl.snap.best temp 2147483647
scoreboard players set bowl.snap.idx temp 1
scoreboard players set bowl.snap.ax temp 68000
scoreboard players set bowl.snap.az temp -18100
scoreboard players set bowl.snap.cur temp 1
function minecraft:ballgame/bowls/target/cmp_point
scoreboard players set bowl.snap.ax temp 68600
scoreboard players set bowl.snap.az temp -18100
scoreboard players set bowl.snap.cur temp 2
function minecraft:ballgame/bowls/target/cmp_point
scoreboard players set bowl.snap.ax temp 68600
scoreboard players set bowl.snap.az temp -17300
scoreboard players set bowl.snap.cur temp 3
function minecraft:ballgame/bowls/target/cmp_point
scoreboard players set bowl.snap.ax temp 68000
scoreboard players set bowl.snap.az temp -17300
scoreboard players set bowl.snap.cur temp 4
function minecraft:ballgame/bowls/target/cmp_point
scoreboard players set bowl.snap.ax temp 68000
scoreboard players set bowl.snap.az temp -16400
scoreboard players set bowl.snap.cur temp 5
function minecraft:ballgame/bowls/target/cmp_point
scoreboard players set bowl.snap.ax temp 68600
scoreboard players set bowl.snap.az temp -16400
scoreboard players set bowl.snap.cur temp 6
function minecraft:ballgame/bowls/target/cmp_point
execute if score bowl.snap.idx temp matches 1 run tp @s 680 -58 -181
execute if score bowl.snap.idx temp matches 2 run tp @s 686 -58 -181
execute if score bowl.snap.idx temp matches 3 run tp @s 686 -58 -173
execute if score bowl.snap.idx temp matches 4 run tp @s 680 -58 -173
execute if score bowl.snap.idx temp matches 5 run tp @s 680 -58 -164
execute if score bowl.snap.idx temp matches 6 run tp @s 686 -58 -164
function minecraft:ballgame/bowls/lib/stop_motion
tag @s remove bowl.moving
