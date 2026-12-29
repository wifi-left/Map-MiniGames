##
## 赛车：每秒逻辑（由 map_main/seconds 在 car.state 1..100 时于 parkourworld 调用）
##
execute unless score car.state state matches 1..100 run return 0

# 保护与夜视（每秒刷新），并确保重生点在赛场（parkourworld）
execute in parkourworld run spawnpoint @a[team=car.play] 642 -58 -108 -180 0
effect give @a[team=car.play] minecraft:resistance 5 25 true
effect give @a[team=car.play] minecraft:night_vision 15 0 true

# 状态 1：场地加载中
execute if score car.state state matches 1 run title @a[team=car.play] actionbar {"color":"gray","text":"赛车：场地加载中……"}

# 状态 2：旁观看场地倒计时
execute if score car.state state matches 2 run scoreboard players remove car.prep board 1
execute if score car.state state matches 2 if score car.prep board matches 1.. run title @a[team=car.play] actionbar [{"text":"旁观观察场地 ","color":"yellow"},{"score":{"name":"car.prep","objective":"board"},"color":"red"},{"text":" 秒后进入准备","color":"gray"}]
execute if score car.state state matches 2 if score car.prep board matches ..0 run return run function minecraft:car_race/resetover

# 状态 3：倒计时 + 模拟发车灯
execute if score car.state state matches 3 run scoreboard players remove car.cd board 1
execute if score car.state state matches 3 if score car.cd board matches 5 run title @a[team=car.play] subtitle {"text":"● ● ● ● ●","color":"red"}
execute if score car.state state matches 3 if score car.cd board matches 4 run title @a[team=car.play] subtitle {"text":"● ● ● ● ","color":"red","extra":[{"text":"●","color":"dark_gray"}]}
execute if score car.state state matches 3 if score car.cd board matches 3 run title @a[team=car.play] subtitle {"text":"● ● ● ","color":"red","extra":[{"text":"● ●","color":"dark_gray"}]}
execute if score car.state state matches 3 if score car.cd board matches 2 run title @a[team=car.play] subtitle {"text":"● ● ","color":"red","extra":[{"text":"● ● ●","color":"dark_gray"}]}
execute if score car.state state matches 3 if score car.cd board matches 1 run title @a[team=car.play] subtitle {"text":"● ","color":"red","extra":[{"text":"● ● ● ●","color":"dark_gray"}]}
execute if score car.state state matches 3 if score car.cd board matches 1.. run title @a[team=car.play] actionbar [{"text":"准备开始：","color":"gray"},{"score":{"name":"car.cd","objective":"board"},"color":"red"},{"text":" 秒","color":"gray"}]
execute if score car.state state matches 3 if score car.cd board matches 1.. as @a[team=car.play] at @s run playsound block.note_block.pling player @s ~ ~ ~ 1 1 1
execute if score car.state state matches 3 as @a[team=car.play,gamemode=adventure] at @s run function minecraft:car_race/kit/ensure
execute if score car.state state matches 3 if score car.cd board matches ..0 run return run function minecraft:car_race/race_start

# 状态 4：正式比赛
execute if score car.state state matches 4 run scoreboard players remove car.time board 1
execute if score car.state state matches 4 run scoreboard players add car.elapsed board 1
execute if score car.state state matches 4 if score car.time board matches ..0 run return run function minecraft:car_race/over/over
execute if score car.state state matches 4 run function minecraft:car_race/step/finish_count
execute if score car.state state matches 4 run function minecraft:car_race/rank/update
execute if score car.state state matches 4 as @a[team=car.play,gamemode=adventure] at @s run function minecraft:car_race/kit/ensure
execute if score car.state state matches 4 as @a[team=car.play,gamemode=adventure] run function minecraft:car_race/hud/update
execute if score car.state state matches 4 as @a[team=car.play,gamemode=spectator,tag=car.finish] run function minecraft:car_race/hud/finished
execute if score car.state state matches 4 as @a[team=car.play,gamemode=spectator,tag=!car.finish] run title @s actionbar {"color":"gray","text":"对局进行中 · 观战中"}

# 状态 100：结算展示
execute if score car.state state matches 100 run title @a[team=car.play] actionbar {"color":"gray","text":"最终排名展示中……"}
