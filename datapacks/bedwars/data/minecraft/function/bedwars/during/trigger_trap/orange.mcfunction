scoreboard players operation bw.traptype bw.board = bw.orange.trap.1 board
scoreboard players operation bw.orange.trap.1 board = bw.orange.trap.2 board
scoreboard players operation bw.orange.trap.2 board = bw.orange.trap.3 board
scoreboard players set bw.orange.trap.3 board -1
tag @a[team=bw.orange] add bw.show.target
function minecraft:bedwars/during/trigger_trap/all
tag @a[team=bw.orange] remove bw.show.target
