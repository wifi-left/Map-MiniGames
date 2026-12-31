##
## 节日游戏：尝试开始（开始告示牌点击 / 小游戏派对调用）
## 开始告示牌点击命令：/function festival/trystart
## 两模式共用同一场地与父入口，同一时间只开一个
##
playsound ui.button.click player @s ~ ~ ~ 1 1 1

# 对局进行中：参与者提示并返回；非参与者走加入/旁观流程
execute if score festival.state state matches 1..99 if entity @s[tag=festival.play] run return run tellraw @s ["§c节日游戏对局正在进行中，你已在本场对局中。"]
execute if score festival.state state matches 1..99 unless entity @s[tag=festival.play] run return run function minecraft:festival/join
execute if score festival.state state matches 100 run return run tellraw @s ["§c上一场正在结算，请稍候再开始。"]

scoreboard players set wait.player tick 0
execute as @a[team=festival,gamemode=adventure] run scoreboard players add wait.player tick 1

## 检测是否禁止启动
scoreboard players set tmp.canplay board 0
execute store result score tmp.canplay board run function admin/play/canplay
execute if score tmp.canplay board matches 0 run tellraw @s ["§c游戏仅管理员可以开始。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canplay board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canplay board matches 0 run return 0

execute if score wait.player tick < festival.cfg.min_players board run tellraw @s ["§c人数不够！请等待至少 2 人！"]
execute if score wait.player tick < festival.cfg.min_players board run playsound entity.enderman.teleport player @s ~ ~ ~ 1 0 1
execute if score wait.player tick >= festival.cfg.min_players board run function minecraft:festival/start
