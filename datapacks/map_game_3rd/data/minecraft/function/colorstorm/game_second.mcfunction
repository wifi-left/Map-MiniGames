scoreboard players remove colorstorm.time board 1
execute if score colorstorm.time board matches ..0 run scoreboard players set colorstorm.time board 0
function minecraft:colorstorm/testfor_over
execute if score colorstorm.state state matches 2..99 run function minecraft:colorstorm/display_tick
