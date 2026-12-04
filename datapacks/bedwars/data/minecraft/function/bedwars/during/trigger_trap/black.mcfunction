scoreboard players operation bw.traptype bw.board = bw.black.trap.1 board
scoreboard players operation bw.black.trap.1 board = bw.black.trap.2 board
scoreboard players operation bw.black.trap.2 board = bw.black.trap.3 board
scoreboard players set bw.black.trap.3 board -1
tag @a[team=bw.black] add bw.show.target
function minecraft:bedwars/during/trigger_trap/all
tag @a[team=bw.black] remove bw.show.target
