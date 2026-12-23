execute unless entity @a[tag=merchant.turn.now,tag=!GLOBAL.SPEC] run return run function minecraft:merchant/during/next_player
execute as @a[tag=merchant.turn.now,tag=!GLOBAL.SPEC] run function minecraft:merchant/player/over_turn
