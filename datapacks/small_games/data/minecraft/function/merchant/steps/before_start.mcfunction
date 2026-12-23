scoreboard players remove merchant.time board 1
execute if score merchant.time board matches 0 run return run function minecraft:merchant/steps/timeout/true_start
tellraw @a[tag=play.total] ["§e游戏将在",{score:{name:"merchant.time",objective:"board"},color:red},"§cs§e后开始"]
execute as @a[tag=play.total] at @s run playsound entity.experience_orb.pickup player @s ~ ~ ~ 0.5 1 0.5
