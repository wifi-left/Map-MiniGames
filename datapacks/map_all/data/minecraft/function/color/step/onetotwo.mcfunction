##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
scoreboard players set color.state state 3
# 每 color.dec 局减 1s（color.dec 缺省/非法时按 2 处理 = 每 2 局减 1s）
execute unless score color.dec state matches 1.. run scoreboard players set color.dec state 2
scoreboard players operation #color.decmod board = color.round tick
scoreboard players operation #color.decmod board %= color.dec state
# 需要能减才减：tre 还有余额、且 tt 不低于 2（减完仍 >= 1s，与 sign 里 maxtime <= time-1 的下限一致）
# 先用标记锁定本次是否减秒，避免先减 tt 后第二条判断条件失效导致 tre 漏减
scoreboard players set #color.can_dec board 0
execute if score #color.decmod board matches 0 if score color.tre tick matches 1.. if score color.tt tick matches 2.. run scoreboard players set #color.can_dec board 1
execute if score #color.can_dec board matches 1 run scoreboard players remove color.tt tick 1
execute if score #color.can_dec board matches 1 run scoreboard players remove color.tre tick 1
scoreboard players operation color.tick tick = color.tt tick
# playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 2 0.1 1
execute as @a[team=play.color] at @s run playsound minecraft:block.note_block.pling player @s ~ ~ ~ 2 2 1
# 最低倒计时 1 秒（与 color.tt 下限保持一致，不再强行抬到 2 秒）
execute if score color.tick tick matches ..1 run scoreboard players set color.tick tick 1
## 时间减少预算用完（tre=0）：从这一轮开始累计极限轮数
execute if score color.tre tick matches ..0 run scoreboard players add color.pvp.count state 1
## 极限时间下再过 color.pvp.after 轮（默认 3）开启 PvP，只触发一次
execute unless score color.pvp.on state matches 1 if score color.pvp.after state matches 1.. if score color.pvp.count state > color.pvp.after state run function minecraft:color/pvp_on
