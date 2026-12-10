execute in minecraft:overworld as @a[gamemode=adventure,team=jumpice] at @s if block ~ ~-1 ~ magma_block run function minecraft:jumpice/died
execute in minecraft:overworld as @a[gamemode=adventure,team=jumpice] at @s if block ~ ~-2 ~ magma_block run function minecraft:jumpice/died

execute in minecraft:overworld as @a[gamemode=adventure,team=jumpice] at @s run kill @e[type=item,distance=..5]