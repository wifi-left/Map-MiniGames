##
## 节奏回响：尝试开始（开始告示牌点击 / 小游戏派对调用）
##
playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players set wait.player tick 0
execute as @a[team=rhythm,gamemode=adventure] run scoreboard players add wait.player tick 1

# 对局进行中：参与者提示对局进行中并返回（避免被切成旁观）；非参与者走加入流程（team join + 旁观）
execute if score rhythm.state state matches 1..99 if entity @s[team=rhythm,scores={rhythm.idx=0..}] run return run tellraw @s ["§c节奏回响对局正在进行中，你已在本场对局中。"]
execute if score rhythm.state state matches 1 if entity @s[team=rhythm,gamemode=adventure] run return run tellraw @s ["§c节奏回响对局正在进行中，你已在本场对局中。"]
execute if score rhythm.state state matches 1..99 unless entity @s[team=rhythm,scores={rhythm.idx=0..}] unless entity @s[team=rhythm,gamemode=adventure] run return run function minecraft:rhythm/join
execute if score rhythm.state state matches 100 run return run tellraw @s ["§c上一场正在结算，请稍候再开始。"]

## 检测是否禁止启动
scoreboard players set tmp.canplay board 0
execute store result score tmp.canplay board run function admin/play/canplay
execute if score tmp.canplay board matches 0 run tellraw @s ["§c游戏仅管理员可以开始。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canplay board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canplay board matches 0 run return 0

execute unless score wait.player tick matches 1.. run tellraw @s ["§c人数不够！请等待至少 1 人！"]
execute unless score wait.player tick matches 1.. run playsound entity.enderman.teleport player @s ~ ~ ~ 1 0 1
execute if score wait.player tick matches 1.. run function minecraft:rhythm/start
