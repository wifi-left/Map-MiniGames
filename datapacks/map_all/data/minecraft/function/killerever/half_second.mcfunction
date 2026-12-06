##
## 密室杀手：杀手互相识别（红色粒子，只有队友可见）
## 由 o_f_tick 每 0.25 秒调用
##
execute as @a[team=play.killer,tag=killer.killer,gamemode=adventure] at @s run function minecraft:killerever/game/killer_particle
