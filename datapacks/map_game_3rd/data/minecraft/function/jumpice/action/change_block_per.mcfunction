execute unless block ~ ~ ~ #ice run return fail
execute if block ~ ~ ~ brittle_ice run setblock ~ ~ ~ air
execute if block ~ ~ ~ packed_ice run setblock ~ ~ ~ brittle_ice
execute if block ~ ~ ~ blue_ice run setblock ~ ~ ~ packed_ice
playsound block.glass.break player @a[team=jumpice] ~ ~ ~ 0.5 1 0
return 1