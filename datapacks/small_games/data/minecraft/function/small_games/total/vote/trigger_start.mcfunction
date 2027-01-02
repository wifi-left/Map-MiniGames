## 玩家 /trigger total.skip（值 1）：发起跳过投票并自动算作一票支持
execute unless entity @s[tag=play.total,tag=!GLOBAL.SPEC] run return 0
execute if score total.game_mode state matches 1 run function minecraft:small_games/total/vote/trigger_start_wur
execute unless score total.game_mode state matches 1 run function minecraft:small_games/total/vote/start_single
