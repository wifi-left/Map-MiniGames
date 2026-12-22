tag @s add dm.fuse
scoreboard players set @s blaze.dm.fuse 30
execute at @s run playsound entity.creeper.primed player @a[distance=..12] ~ ~ ~ 1 1 1
execute at @s run particle minecraft:smoke ~ ~1 ~ 0.2 0.2 0.2 0.02 10 normal
