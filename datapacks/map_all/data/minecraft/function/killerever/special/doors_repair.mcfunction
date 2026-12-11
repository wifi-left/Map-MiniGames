##
## 巨树度假村：卷帘门方块兜底（每秒，非运行状态清空门面）
##
execute unless score killer.door.d1.state board matches 1..3 run fill -334 -45 -370 -332 -47 -370 air
execute unless score killer.door.d2.state board matches 1..3 run fill -321 -45 -359 -321 -47 -357 air
execute unless score killer.door.d3.state board matches 1..3 run fill -345 -45 -359 -345 -47 -357 air
execute unless score killer.door.d4.state board matches 1..3 run fill -334 -45 -346 -332 -47 -346 air
