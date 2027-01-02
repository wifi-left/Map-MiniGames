##
## 采蜜大作战：对局进行中的每秒刷新（模拟蜜蜂采蜜 + 玩家 HUD）
##

# 模拟蜜蜂采蜜：带营火蜂巢与危险蜂巢 1~5 秒随机升 1 级（安全蜂箱不补充）
function minecraft:finder/collect/nodes/step_all

# 玩家 HUD
execute as @a[team=finder,scores={finder.score=-2147483648..},tag=!finder.dead,gamemode=adventure] run function minecraft:finder/collect/hud
execute as @a[team=finder,scores={finder.score=-2147483648..},tag=finder.dead] run title @s actionbar [{"text":"你已倒下，","color":"red"},{"text":"即将在起点满血复活","color":"yellow"}]
