##
## 兽圈争霸：准备阶段 5 秒倒计时
##
scoreboard players remove ranch.time board 1
execute if score ranch.time board matches 1.. run title @a[team=ranch.red] actionbar [{"text":"游戏将在 ","color":"yellow"},{"score":{"name":"ranch.time","objective":"board"},"color":"red"},{"text":" 秒后开始","color":"yellow"}]
execute if score ranch.time board matches 1.. run title @a[team=ranch.blue] actionbar [{"text":"游戏将在 ","color":"yellow"},{"score":{"name":"ranch.time","objective":"board"},"color":"red"},{"text":" 秒后开始","color":"yellow"}]
execute if score ranch.time board matches ..0 run function minecraft:ranch/true_start
