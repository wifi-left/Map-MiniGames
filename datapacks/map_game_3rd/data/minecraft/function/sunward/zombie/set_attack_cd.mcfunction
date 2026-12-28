##
## 阳光守卫战：设置僵尸攻击冷却（常规/精英 22 tick；投掷 44 tick；Boss 18 tick，攻速 +10%）
## 执行者 = 僵尸 @s
##
execute store result score #sunward.d.ztype temp run data get entity @s data.sunward.ztype
execute unless score #sunward.d.ztype temp matches 10..11 unless score #sunward.d.ztype temp matches 20..21 run data modify entity @s data.sunward.cd set value 22
execute if score #sunward.d.ztype temp matches 5 run data modify entity @s data.sunward.cd set value 44
execute if score #sunward.d.ztype temp matches 10..11 run data modify entity @s data.sunward.cd set value 18
execute if score #sunward.d.ztype temp matches 20..21 run data modify entity @s data.sunward.cd set value 18
