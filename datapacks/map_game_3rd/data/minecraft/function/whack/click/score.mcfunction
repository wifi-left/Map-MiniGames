##
## 打地鼠：命中目标计分（执行者 = 命中的玩家 @s；whack.tmp.type = 1普通/2金色/3炸弹）
##
execute if score whack.tmp.type board matches 1 run scoreboard players add @s number 1
execute if score whack.tmp.type board matches 1 run playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1.5
execute if score whack.tmp.type board matches 1 at @s run particle minecraft:happy_villager ~ ~1 ~ 0.3 0.3 0.3 0 6
execute if score whack.tmp.type board matches 2 run scoreboard players add @s number 2
execute if score whack.tmp.type board matches 2 run playsound entity.player.levelup player @s ~ ~ ~ 0.6 1.6
execute if score whack.tmp.type board matches 2 at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.3 0.5 0.3 0.1 8
execute if score whack.tmp.type board matches 3 run function minecraft:whack/click/bomb
