##
## 方块扫雷：踩雷结束本回合（保留已得分数，无完成奖励）
## 踩雷后把棋盘上所有雷格都换成红石块（含踩中的这一格），便于在过渡/结算阶段看到全部雷位。
##
execute in minecraft:overworld as @e[tag=sweeper.cell,tag=sweeper.mine] at @s run setblock ~ ~ ~ redstone_block
tellraw @a[team=sweeper] [{"selector":"@a[team=sweeper,tag=sweeper.current,limit=1]"}," \u00a7c踩到了地雷！\u00a7e本回合结束，得分 \u00a76",{"score":{"name":"sweeper.cur.round","objective":"board"},"color":"gold"}," \u00a7e分。"]
playsound entity.generic.explode block @a[team=sweeper] ~ ~ ~ 1 1 1
return run function minecraft:sweeper/round/finish
