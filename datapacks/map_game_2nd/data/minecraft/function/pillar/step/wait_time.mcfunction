# 每秒逻辑（state=3）：刷新显示、越界标签、随机事件、2 秒伤害与 actionbar

# 由内部 tick 剩余时间换算显示值（秒，向上取整）
scoreboard players set c20 temp 20
scoreboard players set c19 temp 19
scoreboard players set c1200 temp 1200
scoreboard players set c100 temp 100
scoreboard players set c99 temp 99
scoreboard players operation pillar.time tick = pillar.time.remain tick
scoreboard players operation pillar.time tick += c19 temp
scoreboard players operation pillar.time tick /= c20 temp

scoreboard players operation pillar.shrink.time tick = pillar.time.remain tick
scoreboard players operation pillar.shrink.time tick -= c1200 temp
execute if score pillar.shrink.time tick matches ..0 run scoreboard players set pillar.shrink.time tick 0
scoreboard players operation pillar.shrink.time tick += c19 temp
scoreboard players operation pillar.shrink.time tick /= c20 temp

scoreboard players operation pillar.remove.time tick = pillar.round.timer tick
scoreboard players operation pillar.remove.time tick += c19 temp
scoreboard players operation pillar.remove.time tick /= c20 temp

# 竖直安全高度显示（向下取整，负高度特殊处理）
scoreboard players operation pillar.vert.display board = pillar.vert.h100 board
execute if score pillar.vert.display board matches ..-1 run scoreboard players operation pillar.vert.display board -= c99 temp
scoreboard players operation pillar.vert.display board /= c100 temp

# 刷新当前越界标签（供 actionbar 与伤害使用）
function minecraft:pillar/border/update_outside

# 随机事件计时（告示牌选择“关闭”时停止计时与触发）
execute unless score pillar.event.state state matches 4 if score pillar.event.time tick matches 1.. run scoreboard players remove pillar.event.time tick 1
execute unless score pillar.event.state state matches 4 if score pillar.event.time tick matches ..0 run function minecraft:pillar/event/trigger

# 每秒边界外伤害：2 点（1 颗心）outside_border
scoreboard players add pillar.damage.tick tick 1
execute if score pillar.damage.tick tick matches 1.. run function minecraft:pillar/border/damage
execute if score pillar.damage.tick tick matches 1.. run scoreboard players set pillar.damage.tick tick 0

# actionbar：界外红字覆盖原倒计时
title @a[team=pillar,gamemode=survival,tag=pillar.border.outside] actionbar ["\u00a7c\u00a7l已离开安全区！请立即返回！"]

# 界内玩家按阶段显示
execute if score pillar.phase board matches 3 if score pillar.remove.now board matches ..34 run title @a[team=pillar,tag=!pillar.border.outside] actionbar ["\u00a7e缩圈剩余 ",{score:{name:"pillar.shrink.time",objective:"tick"},color:aqua},"\u00a7bs \u00a78| ","\u00a7e下一次缩圈 ",{score:{name:"pillar.remove.time",objective:"tick"},color:aqua},"\u00a7bs"]
execute if score pillar.phase board matches 3 if score pillar.remove.now board matches 35 run title @a[team=pillar,tag=!pillar.border.outside] actionbar ["\u00a7e缩圈剩余 ",{score:{name:"pillar.shrink.time",objective:"tick"},color:aqua},"\u00a7bs \u00a78| ","\u00a7e即将进入竖直缩圈"]
execute if score pillar.phase board matches 4 run title @a[team=pillar,tag=!pillar.border.outside] actionbar ["\u00a7e缩圈剩余 ",{score:{name:"pillar.shrink.time",objective:"tick"},color:aqua},"\u00a7bs \u00a78| ","\u00a7e安全高度 y≤ ",{score:{name:"pillar.vert.display",objective:"board"},color:aqua}]
execute if score pillar.phase board matches 5 run title @a[team=pillar,tag=!pillar.border.outside] actionbar ["\u00a7e距离\u00a76游戏结束\u00a7e还有 ",{score:{name:"pillar.time",objective:"tick"},color:aqua},"\u00a7bs \u00a78| ","\u00a77缩圈已完成"]

# 10 秒预警
execute if score pillar.phase board matches 3 if score pillar.remove.now board matches ..34 if score pillar.remove.time tick matches 10 run tellraw @a[team=pillar] ["\u00a7e距离\u00a7c下一次缩圈\u00a7e还有 \u00a7c10s\u00a7e，请小心！"]
execute if score pillar.phase board matches 3 if score pillar.remove.now board matches ..34 if score pillar.remove.time tick matches 10 as @a[team=pillar] at @s run playsound entity.player.levelup player @s ~ ~ ~ 0.2 2 0.2
execute if score pillar.phase board matches 4 if score pillar.shrink.time tick matches 10 run tellraw @a[team=pillar] ["\u00a7e距离\u00a7c缩圈结束\u00a7e还有 \u00a7c10s\u00a7e，请尽快向下移动！"]
execute if score pillar.phase board matches 4 if score pillar.shrink.time tick matches 10 as @a[team=pillar] at @s run playsound entity.player.levelup player @s ~ ~ ~ 0.5 2 0.5
execute if score pillar.phase board matches 5 if score pillar.time tick matches 10 run tellraw @a[team=pillar] ["\u00a7e距离\u00a76游戏结束\u00a7e还有 \u00a7c10s\u00a7e。"]
execute if score pillar.phase board matches 5 if score pillar.time tick matches 10 as @a[team=pillar] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 2 1
