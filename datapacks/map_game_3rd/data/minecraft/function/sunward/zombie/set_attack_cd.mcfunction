##
## 阳光守卫战：设置僵尸攻击冷却（常规/精英攻击间隔略延长；Boss 保持原间隔）
## 执行者 = 僵尸 @s
##
execute unless score @s sunward.ztype matches 10..11 unless score @s sunward.ztype matches 20..21 run scoreboard players set @s sunward.cd 22
execute if score @s sunward.ztype matches 5 run scoreboard players set @s sunward.cd 44
execute if score @s sunward.ztype matches 10..11 run scoreboard players set @s sunward.cd 20
execute if score @s sunward.ztype matches 20..21 run scoreboard players set @s sunward.cd 20
