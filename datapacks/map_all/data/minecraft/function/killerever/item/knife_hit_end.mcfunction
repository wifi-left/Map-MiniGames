##
## 密室杀手：飞刀命中结算（以飞行实体为 @s）
## 掉落物已经在 knife_hit 里生成在被击中玩家的位置，这里只清理飞行实体
##
tag @a remove killer.knife.hit
playsound entity.arrow.hit_player player @a ~ ~ ~ 1 1 1
kill @s
