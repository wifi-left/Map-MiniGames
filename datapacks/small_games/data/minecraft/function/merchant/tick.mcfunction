# 中文：商贾传奇 英文：Merchant Legend
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{merchant:1}}}}]

# 全局旁观者始终旁观，不参与游戏
execute as @a[tag=GLOBAL.SPEC,tag=merchant.alive] run function minecraft:merchant/leave
execute as @a[tag=GLOBAL.SPEC,tag=merchant.turn.now] run function minecraft:merchant/leave
gamemode spectator @a[tag=GLOBAL.SPEC,team=deskgame,gamemode=!spectator]

# 处理离场玩家的跳回合标记
execute if score desk.merchant.skip board matches 1 run function minecraft:merchant/tick_skip

# 当前回合无在线行动玩家（断线/离场）时立即跳过该回合
execute if score desk.state state matches 2..4 if entity @a[tag=merchant.alive,tag=!GLOBAL.SPEC] unless entity @a[team=deskgame,gamemode=adventure] run function minecraft:merchant/during/next_player

execute if score desk.state state matches 3 run function minecraft:merchant/during/rounding_touzi