##
## 工坊大师：每秒逻辑（由 map_main/second 在 workshop.state 1.. 时调用）
##
execute unless score workshop.state state matches 1..100 run return 0

# 准备/进行/过渡阶段：为全部 16 间工坊补满资源节点与供给箱、修复铁砧
execute if score workshop.state state matches 2..4 as @e[tag=workshop.station] at @s run function workshop/station/replenish

# 清理已掉线重连但档案已停用的上场玩家
execute if score workshop.state state matches 3 as @a[tag=workshop.wave] run function workshop/tick/prune

# 换算显示秒数（向上取整）
scoreboard players operation workshop.hud.raw board = workshop.phase board
execute if score workshop.state state matches 3 run scoreboard players operation workshop.hud.raw board = workshop.time board
scoreboard players add workshop.hud.raw board 19
scoreboard players set workshop.tmp.20 temp 20
scoreboard players operation workshop.hud.sec board = workshop.hud.raw board
scoreboard players operation workshop.hud.sec board /= workshop.tmp.20 temp

# 状态 1：场地加载中
execute if score workshop.state state matches 1 run title @a[team=workshop] actionbar {"text":"工坊加载中……","color":"gray"}

# 状态 2：开局准备倒计时
execute if score workshop.state state matches 2 run title @a[team=workshop] actionbar [{"text":"准备中 ","color":"yellow"},{"score":{"name":"workshop.hud.sec","objective":"board"},"color":"red"},{"text":" s 后开始 | 查看展示台当前订单与加工指引","color":"gray"}]

# 状态 3：上场玩家 HUD（剩余时间 / 完成数 / 当前订单 / 下一单）与旁观 HUD
execute if score workshop.state state matches 3 as @a[team=workshop,tag=workshop.wave] run function workshop/hud/player
execute if score workshop.state state matches 3 as @a[team=workshop,tag=!workshop.wave] run title @s actionbar [{"text":"第 ","color":"gray"},{"score":{"name":"workshop.wave","objective":"board"},"color":"gold"},{"text":" 波进行中 | 剩余 ","color":"gray"},{"score":{"name":"workshop.hud.sec","objective":"board"},"color":"red"},{"text":"s | 旁观/等待中","color":"gray"}]

# 状态 4：波次间过渡
execute if score workshop.state state matches 4 run title @a[team=workshop] actionbar [{"text":"过渡阶段 ","color":"yellow"},{"score":{"name":"workshop.hud.sec","objective":"board"},"color":"red"},{"text":" s 后进入下一阶段","color":"gray"}]

# 状态 100：最终排名展示
execute if score workshop.state state matches 100 run title @a[team=workshop] actionbar {"text":"最终成绩展示中……","color":"gray"}
