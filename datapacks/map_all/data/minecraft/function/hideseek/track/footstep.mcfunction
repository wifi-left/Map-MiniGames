##
## 躲猫猫：移动轨迹（每 0.5 秒一次，只给奔跑/移动中的动物，潜行/烟雾/倒地不显示）
##
execute as @a[team=hide.play.ani,gamemode=adventure,scores={hide.down=0,hide.smoke=0}] at @s unless entity @s[tag=action.sneaking] unless data entity @s {Motion:[0.0d,0.0d,0.0d]} run particle minecraft:snowflake ~ ~0.1 ~ 0.15 0.02 0.15 0 4 normal
execute as @a[team=hide.play.ani,gamemode=adventure,tag=hide.flying] at @s run particle minecraft:end_rod ~ ~ ~ 0.1 0.1 0.1 0 3 normal
execute as @a[team=hide.play.hun,gamemode=adventure,tag=hide.flying] at @s run particle minecraft:end_rod ~ ~ ~ 0.1 0.1 0.1 0 3 normal
