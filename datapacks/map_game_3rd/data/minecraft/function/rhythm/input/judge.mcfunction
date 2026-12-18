##
## 节奏回响：处理一次音符丢弃判定（执行者为玩家，rhythm.drop.note temp 为丢弃编号）
## 仅复现阶段（状态 5）判定；播放/准备/展示阶段只回收补发不判定
##
execute unless entity @s[team=rhythm,tag=rhythm.alive] run return 0
execute unless score rhythm.state state matches 5 run return 0
execute if entity @s[tag=rhythm.passed] run return 0

# 复现阶段每次丢弃都播放仅自己可听/可见的复弹反馈（正确与错误均播放）
function minecraft:rhythm/note/self_req

# 判定前先快照结果，避免 correct 刷新 expect 后影响后续分支
scoreboard players set rhythm.judge.ok temp 0
execute if score rhythm.drop.note temp = @s rhythm.expect run scoreboard players set rhythm.judge.ok temp 1
# 正确与错误互斥分发：快照为 1 推进进度，为 0 立即淘汰
execute if score rhythm.judge.ok temp matches 1 run function minecraft:rhythm/input/correct
execute if score rhythm.judge.ok temp matches 0 run function minecraft:rhythm/eliminate
