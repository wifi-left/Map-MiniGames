##
## 收集类游戏：尝试开始（开始告示牌点击 / 小游戏派对调用）
## 统一入口；彩蛋猎人 / 采蜜大作战的细分流程在 finder/start 按 finder.mode 区分
##
playsound ui.button.click player @s ~ ~ ~ 1 1 1

# 对局进行中：参与者提示并返回；非参与者转为旁观
# 采蜜模式用 finder.score 计分项标识本场参与者；彩蛋模式参与者为冒险模式玩家
execute if score finder.state state matches 1..99 if entity @s[team=finder,scores={finder.score=-2147483648..}] run return run tellraw @s ["§c对局正在进行中，你已在本场对局中。"]
execute if score finder.state state matches 1..99 if entity @s[team=finder,gamemode=adventure] run return run tellraw @s ["§c对局正在进行中，你已在本场对局中。"]
execute if score finder.state state matches 100 run return run tellraw @s ["§c上一场正在结算，请稍候再开始。"]
execute if score finder.state state matches 1..99 run return run function minecraft:finder/spec

scoreboard players set wait.player tick 0
execute as @a[team=finder,gamemode=adventure] run scoreboard players add wait.player tick 1

## 检测是否禁止启动
scoreboard players set tmp.canplay board 0
execute store result score tmp.canplay board run function admin/play/canplay
execute if score tmp.canplay board matches 0 run tellraw @s ["§c游戏仅管理员可以开始。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canplay board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canplay board matches 0 run return 0

execute if score wait.player tick matches ..1 run tellraw @s ["§c人数不够！请等待至少2人！"]
execute if score wait.player tick matches ..1 run playsound entity.enderman.teleport player @s ~ ~ ~ 1 0 1
execute if score wait.player tick matches 2.. run function minecraft:finder/start
