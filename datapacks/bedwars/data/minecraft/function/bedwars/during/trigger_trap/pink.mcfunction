scoreboard players operation bw.traptype bw.board = bw.pink.trap.1 board
scoreboard players operation bw.pink.trap.1 board = bw.pink.trap.2 board
scoreboard players operation bw.pink.trap.2 board = bw.pink.trap.3 board
scoreboard players set bw.pink.trap.3 board -1
tag @a[team=bw.pink] add bw.show.target
function minecraft:bedwars/during/trigger_trap/all
tag @a[team=bw.pink] remove bw.show.target
