##
## 打地鼠：误打炸弹（执行者 = 玩家 @s）
## 扣 1 分（最低 0 分）并进入 1 秒（20 刻）个人冷却
##
execute if score @s number matches 1.. run scoreboard players remove @s number 1
scoreboard players operation @s whack.cd = whack.cfg.bomb_cd board
execute at @s run playsound entity.generic.explode player @s ~ ~ ~ 0.8 1.4
execute at @s run particle minecraft:smoke ~ ~1 ~ 0.3 0.3 0.3 0.02 12
