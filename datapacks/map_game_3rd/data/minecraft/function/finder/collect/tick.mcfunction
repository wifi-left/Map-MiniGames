##
## 采蜜大作战：每 tick 逻辑（由 finder/tick 在 mode 1 时调用）
##
# 准备阶段全员离场（如被跳局移至 play.total）：直接结算
execute if score finder.state state matches 2 unless entity @a[team=finder,scores={finder.score=-2147483648..}] run return run function minecraft:finder/collect/over
execute unless score finder.state state matches 3..99 run return 0

# 全员离场或无人参与：直接结算
execute unless entity @a[team=finder,scores={finder.score=-2147483648..}] run return run function minecraft:finder/collect/over

# 交互点点击（工具补给点 / 交付点）
execute as @e[type=interaction,tag=finder.collect.tool] at @s run function minecraft:finder/collect/interact/tool_click
execute as @e[type=interaction,tag=finder.collect.deliver] at @s run function minecraft:finder/collect/interact/deliver_click

# 玩家互击结算（固定 2 点）
execute as @a[team=finder,tag=finder.hit.atk] run function minecraft:finder/collect/combat/attack
tag @a[team=finder,tag=finder.hit.atk] remove finder.hit.atk
tag @a[team=finder,tag=finder.hit.vic] remove finder.hit.vic
tag @a[team=finder,tag=finder.hit.choose] remove finder.hit.choose

# 蜜蜂蜇刺不使用原版中毒：每 tick 清除参与者的中毒效果
execute as @a[team=finder,scores={finder.score=-2147483648..}] run effect clear @s minecraft:poison

# 死亡复活倒计时（3 秒 = 60 tick）
execute as @a[team=finder,scores={finder.score=-2147483648..},tag=finder.dead] run scoreboard players remove @s finder.respawn 1
execute as @a[team=finder,scores={finder.score=-2147483648..,finder.respawn=..0},tag=finder.dead] run function minecraft:finder/collect/death/respawn

# 清理跑出活动区域的蜜蜂
execute as @e[type=bee,tag=finder.bee] at @s unless entity @s[x=20,y=-45,z=519,dx=128,dy=30,dz=142] run kill @s
