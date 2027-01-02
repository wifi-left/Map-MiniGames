
##
## 方块扫雷：揭开全部安全格完成本回合
## 完成奖励 = 剩余秒数（向上取整）÷10 向下取整，最多 9 分
##
scoreboard players operation sweeper.bonus.sec board = sweeper.time board
scoreboard players add sweeper.bonus.sec board 19
scoreboard players set sweeper.tmp.20 temp 20
scoreboard players operation sweeper.bonus.sec board /= sweeper.tmp.20 temp
scoreboard players set sweeper.tmp.10 temp 10
scoreboard players operation sweeper.bonus board = sweeper.bonus.sec board
scoreboard players operation sweeper.bonus board /= sweeper.tmp.10 temp
execute if score sweeper.bonus board matches 10.. run scoreboard players set sweeper.bonus board 9

scoreboard players operation sweeper.cur.round board += sweeper.bonus board
scoreboard players operation sweeper.cur.total board += sweeper.bonus board

tellraw @a[team=sweeper] [{"selector":"@a[team=sweeper,tag=sweeper.current,limit=1]"}," \u00a7a完成了雷区！\u00a7e剩余时间奖励 \u00a76+",{"score":{"name":"sweeper.bonus","objective":"board"},"color":"gold"}," \u00a7e分，本回合得分 \u00a76",{"score":{"name":"sweeper.cur.round","objective":"board"},"color":"gold"}," \u00a7e分，累计 \u00a76",{"score":{"name":"sweeper.cur.total","objective":"board"},"color":"gold"}," \u00a7e分。"]
playsound entity.player.levelup block @a[team=sweeper] ~ ~ ~ 1 1 1
return run function minecraft:sweeper/round/finish
