##
## 密室杀手：按剩余冷却 tick 刷新经验条
## 等级数字 = 剩余秒数（5 → 1），进度条填充 = 剩余冷却比例
## 以玩家为 @s 执行
##
# 等级：每秒一档（5 → 1）
execute if score @s killer.cd matches 81..100 run xp set @s 5 levels
execute if score @s killer.cd matches 61..80 run xp set @s 4 levels
execute if score @s killer.cd matches 41..60 run xp set @s 3 levels
execute if score @s killer.cd matches 21..40 run xp set @s 2 levels
execute if score @s killer.cd matches 1..20 run xp set @s 1 levels
# 进度点：round(剩余 tick / 100 * 当前等级容量)，上限为容量 - 1
# 等级 5（容量 17）
execute if score @s killer.cd matches 81..85 run xp set @s 14 points
execute if score @s killer.cd matches 86..91 run xp set @s 15 points
execute if score @s killer.cd matches 92..100 run xp set @s 16 points
# 等级 4（容量 15）
execute if score @s killer.cd matches 61..63 run xp set @s 9 points
execute if score @s killer.cd matches 64..69 run xp set @s 10 points
execute if score @s killer.cd matches 70..76 run xp set @s 11 points
execute if score @s killer.cd matches 77..80 run xp set @s 12 points
# 等级 3（容量 13）
execute if score @s killer.cd matches 41..42 run xp set @s 5 points
execute if score @s killer.cd matches 43..49 run xp set @s 6 points
execute if score @s killer.cd matches 50..57 run xp set @s 7 points
execute if score @s killer.cd matches 58..60 run xp set @s 8 points
# 等级 2（容量 11）
execute if score @s killer.cd matches 21..22 run xp set @s 2 points
execute if score @s killer.cd matches 23..31 run xp set @s 3 points
execute if score @s killer.cd matches 32..40 run xp set @s 4 points
# 等级 1（容量 9）
execute if score @s killer.cd matches 1..5 run xp set @s 0 points
execute if score @s killer.cd matches 6..16 run xp set @s 1 points
execute if score @s killer.cd matches 17..20 run xp set @s 2 points
