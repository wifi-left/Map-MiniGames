
##
## 方块扫雷：回合过渡展示下一位玩家
##
title @a[team=sweeper] title [{"text":"\u00a76\u00a7l下一位：","color":"gold"},{"selector":"@a[team=sweeper,tag=sweeper.current,limit=1]","color":"yellow"}]
title @a[team=sweeper] subtitle ["\u00a77准备开始本回合……"]
tellraw @a[team=sweeper] ["\u00a7e下一位：",{"selector":"@a[team=sweeper,tag=sweeper.current,limit=1]"},"\u00a7e，请准备！"]
execute as @a[team=sweeper,tag=sweeper.current] at @s run playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1 1
