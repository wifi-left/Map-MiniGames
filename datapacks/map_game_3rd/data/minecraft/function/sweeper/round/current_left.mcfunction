##
## 方块扫雷：当前回合玩家离场/掉线时结束其回合（保留已得累计分）并轮转下一位
##
tellraw @a[team=sweeper] ["\u00a7e当前玩家已离场，本回合结束。"]
return run function minecraft:sweeper/round/finish
