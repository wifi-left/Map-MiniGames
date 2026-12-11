##
## 巨树度假村：断桥状态机（每 tick）
## killer.door.bridge.state：0 完好 / 1 已断裂；断裂 6s 后自动修复，修复后冷却 10s
##
execute if score killer.door.bridge.cd board matches 1.. run scoreboard players remove killer.door.bridge.cd board 1
execute if score killer.door.bridge.state board matches 1 run scoreboard players add killer.door.bridge.t board 1

execute if score killer.door.bridge.state board matches 1 if score killer.door.bridge.t board matches 1 run fill -352 -48 -359 -347 -48 -357 air
execute if score killer.door.bridge.state board matches 1 if score killer.door.bridge.t board matches 1 positioned -350 -48 -358 run playsound minecraft:block.wood.break player @a[distance=..24] ~ ~ ~ 1 1 1
execute if score killer.door.bridge.state board matches 1 if score killer.door.bridge.t board matches 1 positioned -350 -47.5 -358 run particle minecraft:poof ~ ~ ~ 2.5 0.3 1.5 0 30 normal

execute if score killer.door.bridge.state board matches 1 if score killer.door.bridge.t board matches 120.. run fill -352 -48 -359 -347 -48 -357 minecraft:oak_planks
execute if score killer.door.bridge.state board matches 1 if score killer.door.bridge.t board matches 120.. positioned -350 -48 -358 run playsound minecraft:block.wood.place player @a[distance=..24] ~ ~ ~ 1 1 1
execute if score killer.door.bridge.state board matches 1 if score killer.door.bridge.t board matches 120.. run scoreboard players set killer.door.bridge.state board 0
execute if score killer.door.bridge.state board matches 1 if score killer.door.bridge.t board matches 120.. run scoreboard players set killer.door.bridge.t board 0
execute if score killer.door.bridge.state board matches 1 if score killer.door.bridge.t board matches 120.. run scoreboard players set killer.door.bridge.cd board 200
