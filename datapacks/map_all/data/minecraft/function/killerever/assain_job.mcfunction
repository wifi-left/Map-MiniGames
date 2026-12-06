##
## 密室杀手：身份分配（由 start 调用）
## 杀手数 = 侦探数：killer.settings.killers state 0=自动，1..4=固定对数
##
scoreboard players operation killer.n board = killer.settings.killers state
execute unless score killer.n board matches 1..4 run function minecraft:killerever/game/calc_auto

# 手动设置也压到 floor(人数/2)
scoreboard players operation killer.n.max board = play.killer tick
scoreboard players set 2 board 2
scoreboard players operation killer.n.max board /= 2 board
execute if score killer.n.max board matches ..0 run scoreboard players set killer.n.max board 1
execute if score killer.n board > killer.n.max board run scoreboard players operation killer.n board = killer.n.max board
execute unless score killer.n board matches 1.. run scoreboard players set killer.n board 1

# 逐对分配（每对：1 侦探 + 1 杀手）
execute if score killer.n board matches 1.. as @a[tag=killer.tobeassained,limit=1,sort=random] run function minecraft:killerever/getjob/saver
execute if score killer.n board matches 1.. as @a[tag=killer.tobeassained,limit=1,sort=random] run function minecraft:killerever/getjob/killer
execute if score killer.n board matches 2.. as @a[tag=killer.tobeassained,limit=1,sort=random] run function minecraft:killerever/getjob/saver
execute if score killer.n board matches 2.. as @a[tag=killer.tobeassained,limit=1,sort=random] run function minecraft:killerever/getjob/killer
execute if score killer.n board matches 3.. as @a[tag=killer.tobeassained,limit=1,sort=random] run function minecraft:killerever/getjob/saver
execute if score killer.n board matches 3.. as @a[tag=killer.tobeassained,limit=1,sort=random] run function minecraft:killerever/getjob/killer
execute if score killer.n board matches 4.. as @a[tag=killer.tobeassained,limit=1,sort=random] run function minecraft:killerever/getjob/saver
execute if score killer.n board matches 4.. as @a[tag=killer.tobeassained,limit=1,sort=random] run function minecraft:killerever/getjob/killer
execute as @a[tag=killer.tobeassained] run function minecraft:killerever/getjob/normal

# 通告人数
scoreboard players operation killer.tmp.pairs board = killer.n board
scoreboard players set 2 board 2
scoreboard players operation killer.tmp.pairs board *= 2 board
scoreboard players operation killer.tmp.normal board = play.killer tick
scoreboard players operation killer.tmp.normal board -= killer.tmp.pairs board
tellraw @a[team=play.killer] ["§b§l密室杀手 ＞ §6本局：§c",{"score":{"name":"killer.n","objective":"board"}}," 名杀手 §7/ §b",{"score":{"name":"killer.n","objective":"board"}}," 名侦探 §7/ §a",{"score":{"name":"killer.tmp.normal","objective":"board"}}," 名平民"]
