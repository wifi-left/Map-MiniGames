## 玩家 /trigger total.skip set 2：支持当前跳过投票
execute unless entity @s[tag=play.total,tag=!GLOBAL.SPEC] run return 0
execute if score total.game_mode state matches 1 run function minecraft:small_games/total/vote/trigger_support_wur
execute unless score total.game_mode state matches 1 run function minecraft:small_games/total/vote/support_single
