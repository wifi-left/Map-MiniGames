##
## 抢尾巴：每秒逻辑（由 map_main/seconds 在 tail_tag.state 1.. 时调用）
##
execute unless score tail_tag.state state matches 1..100 run return 0

# 全场抗性提升 25：玩家之间/环境不扣血
effect give @a[team=tail_tag] minecraft:resistance 2 25 true

# 状态 1：场地加载中
execute if score tail_tag.state state matches 1 run title @a[team=tail_tag] actionbar {"color":"gray","text":"场地加载中……"}

# 状态 2：准备倒计时
execute if score tail_tag.state state matches 2 run scoreboard players remove tail_tag.phase board 1
execute if score tail_tag.state state matches 2 if score tail_tag.phase board matches 1.. run title @a[team=tail_tag] actionbar [{"text":"准备中 ","color":"yellow"},{"score":{"name":"tail_tag.phase","objective":"board"},"color":"red"},{"text":" 秒后开始","color":"gray"}]
execute if score tail_tag.state state matches 2 if score tail_tag.phase board matches ..0 run return run function minecraft:tail_tag/resetover

# 状态 3..99：先给持尾者每秒 +1 分（复用 number），再倒计时与 HUD
execute if score tail_tag.state state matches 3..99 run scoreboard players add @a[tag=tail_tag.play,gamemode=adventure,tag=tail_tag.has] number 1
execute if score tail_tag.state state matches 3..99 run scoreboard players remove tail_tag.time board 1
execute if score tail_tag.state state matches 3..99 if score tail_tag.time board matches ..0 run return run function minecraft:tail_tag/over/over
# 没尾巴提前结束。
execute if score tail_tag.state state matches 3..99 unless entity @a[tag=tail_tag.has,team=tail_tag,gamemode=adventure] run return run function minecraft:tail_tag/over/over

execute if score tail_tag.state state matches 3..99 as @a[tag=tail_tag.play,gamemode=adventure] run function minecraft:tail_tag/hud
execute if score tail_tag.state state matches 3..99 as @a[team=tail_tag,tag=!tail_tag.play] run title @s actionbar {"color":"gray","text":"对局进行中 · 旁观中"}

# 状态 100：结算展示
execute if score tail_tag.state state matches 100 run title @a[team=tail_tag] actionbar {"color":"gray","text":"最终排名展示中……"}
