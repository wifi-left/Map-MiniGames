scoreboard players set merchant.state state 2
execute in lobby as @e[tag=merchant.npc,type=armor_stand] run function minecraft:merchant/player/action/npc/die
function minecraft:merchant/during/new_round
