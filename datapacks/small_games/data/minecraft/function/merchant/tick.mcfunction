# 中文：商贾传奇 英文：Merchant Legend
# NPC 待机动画与事件飘字始终推进（棋盘位于 lobby，本函数由 main 在 lobby 调度）
execute as @e[tag=merchant.npc,type=armor_stand] at @s run function minecraft:merchant/animation/npc_tick
execute as @e[type=text_display,tag=merchant.float] at @s run function minecraft:merchant/animation/fx_tick

# 嵌套小游戏期间冻结商贾回合逻辑
execute if score merchant.minigame state matches 1 run return 0

kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{merchant:1}}}}]
# 非摇骰阶段清理可能残留的骰子展示实体
execute unless score merchant.state state matches 3 run function minecraft:merchant/animation/dice_clean

# 全局旁观者始终旁观，不参与游戏
execute as @a[tag=GLOBAL.SPEC,tag=merchant.alive] run function minecraft:merchant/leave
execute as @a[tag=GLOBAL.SPEC,tag=merchant.turn.now] run function minecraft:merchant/leave
gamemode spectator @a[tag=GLOBAL.SPEC,tag=merchant.player,gamemode=!spectator]

# 处理离场玩家的跳回合标记
execute if score merchant.skip board matches 1 run function minecraft:merchant/tick_skip

# 当前回合无在线行动玩家（断线/离场）时立即跳过该回合
execute if score merchant.state state matches 2..4 if entity @a[tag=merchant.alive,tag=!GLOBAL.SPEC] unless entity @a[tag=merchant.alive,tag=!GLOBAL.SPEC,gamemode=adventure] run function minecraft:merchant/during/next_player

execute if score merchant.state state matches 3 run function minecraft:merchant/during/rounding_touzi
