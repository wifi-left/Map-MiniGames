##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# say 1
execute if score disaster.snow.state state matches 1.. in airworld run function minecraft:disaster/snow/1_4_tick

function o_f_tick
execute if score zombie.state state matches 1.. run function zombieever/o_f_tick

spawnpoint @a[team=wait.zombie] -202 17 353

execute if score zombie.debug state matches 1 run function zombieever/test/display
execute if score battle.state state matches 1.. in overworld run function battle/second

effect give @a[team=wait.battle] resistance 5 25 true
effect give @a[team=wait.battle] regeneration 5 25 true

effect give @a[team=wait.tntwars] resistance 5 25 true
effect give @a[team=play.tntwars] resistance 5 25 true

effect give @a[team=hide.wait] resistance 5 25 true
effect give @a[team=hide.wait2] resistance 5 25 true
effect give @a[team=hide.killer] resistance 5 25 true
effect give @a[team=hide.killer] strength 2 20 true
effect give @a[team=hide.killer] glowing 2 2 true

execute if score btw.state state matches 1.. in overworld run function boatwars/second

execute if score duel.state state matches 1.. run function minecraft:duel/hftick

execute if score miner.state state matches 1.. in airworld run function miner/second
execute if score mining.state state matches 1.. in airworld run function mining/second
execute if score chair.state state matches 1.. in overworld run function chair/second
execute if score build_parkour.state state matches 1.. in parkourworld run function minecraft:build_parkour/second
execute if score finder.state state matches 1.. in overworld run function minecraft:finder/second
execute if score build_guess.state state matches 1.. in parkourworld run function minecraft:build_guess/second
execute if score jumpice.state state matches 1.. in overworld run function minecraft:jumpice/second
execute if score colorstorm.state state matches 1.. in overworld run function minecraft:colorstorm/second
execute if score gemheist.state state matches 1..99 in overworld run function minecraft:gemheist/second

