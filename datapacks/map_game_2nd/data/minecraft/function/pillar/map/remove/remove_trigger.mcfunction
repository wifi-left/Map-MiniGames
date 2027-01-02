# 缩圈进度推进（水平）
# 由 pillar/phase/horizontal_tick 在轮次计时归零时调用
execute if score pillar.remove.now board matches 35.. run return 0
scoreboard players add pillar.remove.now board 1
scoreboard players operation pillar.round.progress board = pillar.remove.now board
scoreboard players add pillar.round.progress board 1

tellraw @a[team=pillar] ["\u00a76地图已经缩圈！四周缩圈进度：",{score:{name:"pillar.round.progress",objective:"board"},color:green},"\u00a76/\u00a7b36"]
execute if score pillar.remove.now board matches 35 run tellraw @a[team=pillar] ["\u00a7c已缩圈至 7×7！"]
execute as @a[team=pillar] at @s run playsound entity.player.levelup player @s ~ ~ ~ 0.2 1.5 0.2

# 换下一轮间隔：前 12 轮最慢，中间 12 轮中等，最后 12 轮最快（先慢后快）
execute if score pillar.remove.now board matches ..34 run function minecraft:pillar/phase/reload_round_timer
# 已缩到 7×7 时把倒计时临时指向竖直阶段开始，避免 actionbar 显示下一次缩圈 0s
execute if score pillar.remove.now board matches 35 run scoreboard players operation pillar.round.timer tick = pillar.horiz.remain tick
