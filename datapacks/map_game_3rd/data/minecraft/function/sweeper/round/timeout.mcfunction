
##
## 方块扫雷：时间耗尽结束本回合（保留已得分数，无完成奖励）
##
tellraw @a[team=sweeper] [{"selector":"@a[team=sweeper,tag=sweeper.current,limit=1]"}," \u00a7c时间耗尽！\u00a7e本回合结束，得分 \u00a76",{"score":{"name":"sweeper.cur.round","objective":"board"},"color":"gold"}," \u00a7e分。"]
playsound block.note_block.bass block @a[team=sweeper] ~ ~ ~ 1 0.8 1
return run function minecraft:sweeper/round/finish
