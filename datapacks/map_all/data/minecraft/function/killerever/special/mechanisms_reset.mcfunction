##
## 巨树度假村：机关复位（卷帘门 / 断桥）
##
scoreboard players set killer.door.d1.state board 0
scoreboard players set killer.door.d1.t board 0
scoreboard players set killer.door.d1.cd board 0
scoreboard players set killer.door.d2.state board 0
scoreboard players set killer.door.d2.t board 0
scoreboard players set killer.door.d2.cd board 0
scoreboard players set killer.door.d3.state board 0
scoreboard players set killer.door.d3.t board 0
scoreboard players set killer.door.d3.cd board 0
scoreboard players set killer.door.d4.state board 0
scoreboard players set killer.door.d4.t board 0
scoreboard players set killer.door.d4.cd board 0

# 卷帘门恢复为空气
fill -334 -45 -370 -332 -47 -370 air
fill -321 -45 -359 -321 -47 -357 air
fill -345 -45 -359 -345 -47 -357 air
fill -334 -45 -346 -332 -47 -346 air

# 断桥恢复
scoreboard players set killer.door.bridge.state board 0
scoreboard players set killer.door.bridge.t board 0
scoreboard players set killer.door.bridge.cd board 0
fill -352 -48 -359 -347 -48 -357 minecraft:oak_planks
