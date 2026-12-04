scoreboard players operation bw.traptype bw.board = bw.white.trap.1 board
scoreboard players operation bw.white.trap.1 board = bw.white.trap.2 board
scoreboard players operation bw.white.trap.2 board = bw.white.trap.3 board
scoreboard players set bw.white.trap.3 board -1
tag @a[team=bw.white] add bw.show.target
function minecraft:bedwars/during/trigger_trap/all
tag @a[team=bw.white] remove bw.show.target
