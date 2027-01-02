##
## 方块问答王：建立玩家档案、抽题并进入 5 秒准备倒计时
##
scoreboard players set quizzer.pcount board 0
execute as @a[team=quizzer,gamemode=adventure] run scoreboard players add quizzer.pcount board 1
execute if score quizzer.pcount board matches ..0 run return run function minecraft:quizzer/abort

# 全员就位：参与者保持冒险模式在答题位置，旁观者保持旁观模式在同位置旁观
execute in minecraft:overworld run gamemode spectator @a[team=quizzer,gamemode=spectator]
execute as @a[team=quizzer,gamemode=adventure] run function player:clear_effect_and_item
execute as @a[team=quizzer,gamemode=adventure] run function player:full_health
execute in minecraft:overworld run tp @a[team=quizzer,gamemode=adventure] -452 -62 419 0 0
execute in minecraft:overworld run spawnpoint @a[team=quizzer,gamemode=adventure] -452 -62 419 0 0
execute in minecraft:overworld run tp @a[team=quizzer,gamemode=spectator] -452 -62 419 0 0

# 建立玩家档案 marker（保存名字/总分/名次，供离场/掉线后仍参与最终排名）
scoreboard players set quizzer.alloc board 0
execute as @a[team=quizzer,gamemode=adventure] run function minecraft:quizzer/state/create_marker

# 随机抽题（MC/MAP 与 AI 各半，AI 不超过 MC，同一场不重复）
function minecraft:quizzer/state/draw

# 展示区与准备界面
function minecraft:quizzer/display/create
function minecraft:quizzer/display/prepare

# 运行状态：准备倒计时
scoreboard players set quizzer.state state 2
scoreboard players operation quizzer.total_q board = quizzer.count board
scoreboard players set quizzer.qno board 0
scoreboard players set quizzer.qidx board 0
scoreboard players operation quizzer.time board = quizzer.cfg.prepare board
function minecraft:quizzer/hud_time
scoreboard players set quizzer.top board 0
scoreboard players operation quizzer.resp.active board = quizzer.pcount board
scoreboard players set quizzer.resp.done board 0
scoreboard players set quizzer.cur.ans board 0

title @a[team=quizzer] title {bold:true,color:"gold",text:"方块问答王"}
title @a[team=quizzer] subtitle [{"text":"5 秒后开始！","color":"yellow"}]
tellraw @a[team=quizzer] ["\n §6§l方块问答王 §7| \u00a7e本场共 ",{"score":{"name":"quizzer.total_q","objective":"board"},"color":"yellow"}," 题\n §7每题限时 \u00a7b",{"score":{"name":"quizzer.cfg.limit_sec","objective":"board"},"color":"aqua"}," 秒；右键快捷栏 \u00a7c2\u00a77/\u00a7e4\u00a77/\u00a7a6\u00a77/\u00a7b8 \u00a77格的彩色回答物品提交 A/B/C/D。\n"]
execute as @a[team=quizzer,gamemode=adventure] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
