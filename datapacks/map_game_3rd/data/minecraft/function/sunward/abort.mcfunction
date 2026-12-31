##
## 阳光守卫战：无参与者可开局/继续时中止
##
scoreboard players set sunward.state state 0
schedule clear minecraft:sunward/round/after_end
tellraw @a[team=sunward] ["§c阳光守卫战已中止（没有参与者）。"]
function minecraft:sunward/cleanup/world
execute as @a[tag=sunward.play] run function minecraft:sunward/cleanup/players
execute in minecraft:overworld run forceload remove -677 31 -619 141
