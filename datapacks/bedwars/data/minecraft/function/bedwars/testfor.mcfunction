# 床破坏
execute unless score bw.mode state matches 7 if score bw.state state matches 1..5 if score bd.blue state matches 1.. as @e[tag=bw.bed.blue,limit=1] at @s unless block ~ ~ ~ blue_bed run function minecraft:bedwars/during/beddestroy/blue
execute unless score bw.mode state matches 7 if score bw.state state matches 1..5 if score bd.green state matches 1.. as @e[tag=bw.bed.green,limit=1] at @s unless block ~ ~ ~ lime_bed run function minecraft:bedwars/during/beddestroy/green
execute unless score bw.mode state matches 7 if score bw.state state matches 1..5 if score bd.yellow state matches 1.. as @e[tag=bw.bed.yellow,limit=1] at @s unless block ~ ~ ~ yellow_bed run function minecraft:bedwars/during/beddestroy/yellow
execute unless score bw.mode state matches 7 if score bw.state state matches 1..5 if score bd.red state matches 1.. as @e[tag=bw.bed.red,limit=1] at @s unless block ~ ~ ~ red_bed run function minecraft:bedwars/during/beddestroy/red
execute unless score bw.mode state matches 7 if score bw.state state matches 1..5 if score bd.orange state matches 1.. as @e[tag=bw.bed.orange,limit=1] at @s unless block ~ ~ ~ orange_bed run function minecraft:bedwars/during/beddestroy/orange
execute unless score bw.mode state matches 7 if score bw.state state matches 1..5 if score bd.black state matches 1.. as @e[tag=bw.bed.black,limit=1] at @s unless block ~ ~ ~ black_bed run function minecraft:bedwars/during/beddestroy/black
execute unless score bw.mode state matches 7 if score bw.state state matches 1..5 if score bd.white state matches 1.. as @e[tag=bw.bed.white,limit=1] at @s unless block ~ ~ ~ white_bed run function minecraft:bedwars/during/beddestroy/white
execute unless score bw.mode state matches 7 if score bw.state state matches 1..5 if score bd.pink state matches 1.. as @e[tag=bw.bed.pink,limit=1] at @s unless block ~ ~ ~ pink_bed run function minecraft:bedwars/during/beddestroy/pink

# 陷阱
execute if score bd.blue state matches 1.. as @e[tag=bw.bed.blue,limit=1] at @s if block ~ ~ ~ blue_bed run function minecraft:bedwars/during/trapdetect/blue
execute if score bd.green state matches 1.. as @e[tag=bw.bed.green,limit=1] at @s if block ~ ~ ~ lime_bed run function minecraft:bedwars/during/trapdetect/green
execute if score bd.yellow state matches 1.. as @e[tag=bw.bed.yellow,limit=1] at @s if block ~ ~ ~ yellow_bed run function minecraft:bedwars/during/trapdetect/yellow
execute if score bd.red state matches 1.. as @e[tag=bw.bed.red,limit=1] at @s if block ~ ~ ~ red_bed run function minecraft:bedwars/during/trapdetect/red
execute if score bd.orange state matches 1.. as @e[tag=bw.bed.orange,limit=1] at @s if block ~ ~ ~ orange_bed run function minecraft:bedwars/during/trapdetect/orange
execute if score bd.black state matches 1.. as @e[tag=bw.bed.black,limit=1] at @s if block ~ ~ ~ black_bed run function minecraft:bedwars/during/trapdetect/black
execute if score bd.white state matches 1.. as @e[tag=bw.bed.white,limit=1] at @s if block ~ ~ ~ white_bed run function minecraft:bedwars/during/trapdetect/white
execute if score bd.pink state matches 1.. as @e[tag=bw.bed.pink,limit=1] at @s if block ~ ~ ~ pink_bed run function minecraft:bedwars/during/trapdetect/pink

