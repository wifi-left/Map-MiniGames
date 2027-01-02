## 小游戏派对：跳过当前游戏投票的每 tick 触发派发
# 只在允许投票的阶段对对应范围玩家启用 /trigger total.skip
execute if score total.game_mode state matches 0 if score gametotal state matches 1..1000 run scoreboard players enable @a[tag=play.total,tag=!GLOBAL.SPEC] total.skip
execute if score total.game_mode state matches 2 if score merchant.minigame state matches 1 if score gametotal state matches 1..1000 run scoreboard players enable @a[tag=play.total,tag=!GLOBAL.SPEC] total.skip
execute if score total.game_mode state matches 1 if score gametotal state matches 5 if score total.a.hastarted board matches 0..1 run scoreboard players enable @a[tag=play.total,tag=total.sel.a,tag=!GLOBAL.SPEC] total.skip
execute if score total.game_mode state matches 1 if score gametotal state matches 5 if score total.b.hastarted board matches 0..1 run scoreboard players enable @a[tag=play.total,tag=total.sel.b,tag=!GLOBAL.SPEC] total.skip
# 派发触发值：1 发起并自动支持 / 2 支持 / 3 反对
execute as @a[scores={total.skip=1}] run function minecraft:small_games/total/vote/trigger_start
execute as @a[scores={total.skip=2}] run function minecraft:small_games/total/vote/trigger_support
execute as @a[scores={total.skip=3}] run function minecraft:small_games/total/vote/trigger_oppose
scoreboard players reset @a[scores={total.skip=1..}] total.skip
