## 执行者 = 场内的雪球，位置 = 雪球；每 tick 兜底识别未挂影子的雪球
## 1) 用 execute on origin 读取投掷者，给当前雪球打上对应颜色标签
execute on origin if entity @s[team=colorstorm] if score @s number matches 0 run tag @e[type=snowball,tag=!colorstorm.snow.attached,distance=..0.5,sort=nearest,limit=1] add colorstorm.snow.red
execute on origin if entity @s[team=colorstorm] if score @s number matches 1 run tag @e[type=snowball,tag=!colorstorm.snow.attached,distance=..0.5,sort=nearest,limit=1] add colorstorm.snow.blue
execute on origin if entity @s[team=colorstorm] if score @s number matches 2 run tag @e[type=snowball,tag=!colorstorm.snow.attached,distance=..0.5,sort=nearest,limit=1] add colorstorm.snow.yellow
execute on origin if entity @s[team=colorstorm] if score @s number matches 3 run tag @e[type=snowball,tag=!colorstorm.snow.attached,distance=..0.5,sort=nearest,limit=1] add colorstorm.snow.green
## 2) origin 取不到时退回最近的本局玩家（场地内只有本局玩家）
execute unless entity @s[tag=colorstorm.snow.red] unless entity @s[tag=colorstorm.snow.blue] unless entity @s[tag=colorstorm.snow.yellow] unless entity @s[tag=colorstorm.snow.green] run execute as @a[team=colorstorm,gamemode=adventure,sort=nearest,limit=1,distance=..8] run function minecraft:colorstorm/snowball_claim_fallback
## 3) 已上色则挂影子
execute if entity @s[tag=colorstorm.snow.red] run function minecraft:colorstorm/snowball_attach
execute if entity @s[tag=colorstorm.snow.blue] run function minecraft:colorstorm/snowball_attach
execute if entity @s[tag=colorstorm.snow.yellow] run function minecraft:colorstorm/snowball_attach
execute if entity @s[tag=colorstorm.snow.green] run function minecraft:colorstorm/snowball_attach
