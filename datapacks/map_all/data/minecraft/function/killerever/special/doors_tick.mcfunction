##
## 巨树度假村：卷帘门状态机（每 tick）
## 分数在 board 计分板，前缀 killer.door.d<N>
## 0 待机 / 1 关门 1s / 2 关闭 5s / 3 开门 1s；开门结束冷却 5s
##
# ===== 1 号门 =====
execute if score killer.door.d1.cd board matches 1.. run scoreboard players remove killer.door.d1.cd board 1
# 关门：从上往下
execute if score killer.door.d1.state board matches 1 run scoreboard players add killer.door.d1.t board 1
execute if score killer.door.d1.state board matches 1 positioned -334 -47 -370 as @a[team=play.killer,gamemode=adventure,dx=2,dy=2,dz=0] at @s run function minecraft:killerever/died
execute if score killer.door.d1.state board matches 1 if score killer.door.d1.t board matches 1 run fill -334 -45 -370 -332 -45 -370 minecraft:iron_block
execute if score killer.door.d1.state board matches 1 if score killer.door.d1.t board matches 1 positioned -333 -46 -370 run playsound minecraft:block.iron_door.close player @a[distance=..24] ~ ~ ~ 1 1 1
execute if score killer.door.d1.state board matches 1 if score killer.door.d1.t board matches 7 run fill -334 -46 -370 -332 -46 -370 minecraft:iron_block
execute if score killer.door.d1.state board matches 1 if score killer.door.d1.t board matches 13 run fill -334 -47 -370 -332 -47 -370 minecraft:iron_block
execute if score killer.door.d1.state board matches 1 if score killer.door.d1.t board matches 13 positioned -333 -46 -370 run playsound minecraft:block.iron_trapdoor.close player @a[distance=..24] ~ ~ ~ 1 1 1
execute if score killer.door.d1.state board matches 1 if score killer.door.d1.t board matches 20.. run scoreboard players set killer.door.d1.state board 2
execute if score killer.door.d1.state board matches 1 if score killer.door.d1.t board matches 20.. run scoreboard players set killer.door.d1.t board 0
# 关闭 5 秒
execute if score killer.door.d1.state board matches 2 run scoreboard players add killer.door.d1.t board 1
execute if score killer.door.d1.state board matches 2 if score killer.door.d1.t board matches 100.. run scoreboard players set killer.door.d1.state board 3
execute if score killer.door.d1.state board matches 2 if score killer.door.d1.t board matches 100.. run scoreboard players set killer.door.d1.t board 0
# 开门：从下往上；t>=20 时兜底清空整个门面
execute if score killer.door.d1.state board matches 3 run scoreboard players add killer.door.d1.t board 1
execute if score killer.door.d1.state board matches 3 if score killer.door.d1.t board matches 1 positioned -333 -46 -370 run playsound minecraft:block.iron_door.open player @a[distance=..24] ~ ~ ~ 1 1 1
execute if score killer.door.d1.state board matches 3 if score killer.door.d1.t board matches 1 run fill -334 -47 -370 -332 -47 -370 air
execute if score killer.door.d1.state board matches 3 if score killer.door.d1.t board matches 7 run fill -334 -46 -370 -332 -46 -370 air
execute if score killer.door.d1.state board matches 3 if score killer.door.d1.t board matches 13 run fill -334 -45 -370 -332 -45 -370 air
execute if score killer.door.d1.state board matches 3 if score killer.door.d1.t board matches 20.. run fill -334 -45 -370 -332 -47 -370 air
execute if score killer.door.d1.state board matches 3 if score killer.door.d1.t board matches 20.. run scoreboard players set killer.door.d1.state board 0
execute if score killer.door.d1.state board matches 3 if score killer.door.d1.t board matches 20.. run scoreboard players set killer.door.d1.t board 0
execute if score killer.door.d1.state board matches 3 if score killer.door.d1.t board matches 20.. run scoreboard players set killer.door.d1.cd board 100
# ===== 2 号门 =====
execute if score killer.door.d2.cd board matches 1.. run scoreboard players remove killer.door.d2.cd board 1
# 关门：从上往下
execute if score killer.door.d2.state board matches 1 run scoreboard players add killer.door.d2.t board 1
execute if score killer.door.d2.state board matches 1 positioned -321 -47 -359 as @a[team=play.killer,gamemode=adventure,dx=0,dy=2,dz=2] at @s run function minecraft:killerever/died
execute if score killer.door.d2.state board matches 1 if score killer.door.d2.t board matches 1 run fill -321 -45 -359 -321 -45 -357 minecraft:iron_block
execute if score killer.door.d2.state board matches 1 if score killer.door.d2.t board matches 1 positioned -321 -46 -358 run playsound minecraft:block.iron_door.close player @a[distance=..24] ~ ~ ~ 1 1 1
execute if score killer.door.d2.state board matches 1 if score killer.door.d2.t board matches 7 run fill -321 -46 -359 -321 -46 -357 minecraft:iron_block
execute if score killer.door.d2.state board matches 1 if score killer.door.d2.t board matches 13 run fill -321 -47 -359 -321 -47 -357 minecraft:iron_block
execute if score killer.door.d2.state board matches 1 if score killer.door.d2.t board matches 13 positioned -321 -46 -358 run playsound minecraft:block.iron_trapdoor.close player @a[distance=..24] ~ ~ ~ 1 1 1
execute if score killer.door.d2.state board matches 1 if score killer.door.d2.t board matches 20.. run scoreboard players set killer.door.d2.state board 2
execute if score killer.door.d2.state board matches 1 if score killer.door.d2.t board matches 20.. run scoreboard players set killer.door.d2.t board 0
# 关闭 5 秒
execute if score killer.door.d2.state board matches 2 run scoreboard players add killer.door.d2.t board 1
execute if score killer.door.d2.state board matches 2 if score killer.door.d2.t board matches 100.. run scoreboard players set killer.door.d2.state board 3
execute if score killer.door.d2.state board matches 2 if score killer.door.d2.t board matches 100.. run scoreboard players set killer.door.d2.t board 0
# 开门：从下往上；t>=20 时兜底清空整个门面
execute if score killer.door.d2.state board matches 3 run scoreboard players add killer.door.d2.t board 1
execute if score killer.door.d2.state board matches 3 if score killer.door.d2.t board matches 1 positioned -321 -46 -358 run playsound minecraft:block.iron_door.open player @a[distance=..24] ~ ~ ~ 1 1 1
execute if score killer.door.d2.state board matches 3 if score killer.door.d2.t board matches 1 run fill -321 -47 -359 -321 -47 -357 air
execute if score killer.door.d2.state board matches 3 if score killer.door.d2.t board matches 7 run fill -321 -46 -359 -321 -46 -357 air
execute if score killer.door.d2.state board matches 3 if score killer.door.d2.t board matches 13 run fill -321 -45 -359 -321 -45 -357 air
execute if score killer.door.d2.state board matches 3 if score killer.door.d2.t board matches 20.. run fill -321 -45 -359 -321 -47 -357 air
execute if score killer.door.d2.state board matches 3 if score killer.door.d2.t board matches 20.. run scoreboard players set killer.door.d2.state board 0
execute if score killer.door.d2.state board matches 3 if score killer.door.d2.t board matches 20.. run scoreboard players set killer.door.d2.t board 0
execute if score killer.door.d2.state board matches 3 if score killer.door.d2.t board matches 20.. run scoreboard players set killer.door.d2.cd board 100
# ===== 3 号门 =====
execute if score killer.door.d3.cd board matches 1.. run scoreboard players remove killer.door.d3.cd board 1
# 关门：从上往下
execute if score killer.door.d3.state board matches 1 run scoreboard players add killer.door.d3.t board 1
execute if score killer.door.d3.state board matches 1 positioned -345 -47 -359 as @a[team=play.killer,gamemode=adventure,dx=0,dy=2,dz=2] at @s run function minecraft:killerever/died
execute if score killer.door.d3.state board matches 1 if score killer.door.d3.t board matches 1 run fill -345 -45 -359 -345 -45 -357 minecraft:iron_block
execute if score killer.door.d3.state board matches 1 if score killer.door.d3.t board matches 1 positioned -345 -46 -358 run playsound minecraft:block.iron_door.close player @a[distance=..24] ~ ~ ~ 1 1 1
execute if score killer.door.d3.state board matches 1 if score killer.door.d3.t board matches 7 run fill -345 -46 -359 -345 -46 -357 minecraft:iron_block
execute if score killer.door.d3.state board matches 1 if score killer.door.d3.t board matches 13 run fill -345 -47 -359 -345 -47 -357 minecraft:iron_block
execute if score killer.door.d3.state board matches 1 if score killer.door.d3.t board matches 13 positioned -345 -46 -358 run playsound minecraft:block.iron_trapdoor.close player @a[distance=..24] ~ ~ ~ 1 1 1
execute if score killer.door.d3.state board matches 1 if score killer.door.d3.t board matches 20.. run scoreboard players set killer.door.d3.state board 2
execute if score killer.door.d3.state board matches 1 if score killer.door.d3.t board matches 20.. run scoreboard players set killer.door.d3.t board 0
# 关闭 5 秒
execute if score killer.door.d3.state board matches 2 run scoreboard players add killer.door.d3.t board 1
execute if score killer.door.d3.state board matches 2 if score killer.door.d3.t board matches 100.. run scoreboard players set killer.door.d3.state board 3
execute if score killer.door.d3.state board matches 2 if score killer.door.d3.t board matches 100.. run scoreboard players set killer.door.d3.t board 0
# 开门：从下往上；t>=20 时兜底清空整个门面
execute if score killer.door.d3.state board matches 3 run scoreboard players add killer.door.d3.t board 1
execute if score killer.door.d3.state board matches 3 if score killer.door.d3.t board matches 1 positioned -345 -46 -358 run playsound minecraft:block.iron_door.open player @a[distance=..24] ~ ~ ~ 1 1 1
execute if score killer.door.d3.state board matches 3 if score killer.door.d3.t board matches 1 run fill -345 -47 -359 -345 -47 -357 air
execute if score killer.door.d3.state board matches 3 if score killer.door.d3.t board matches 7 run fill -345 -46 -359 -345 -46 -357 air
execute if score killer.door.d3.state board matches 3 if score killer.door.d3.t board matches 13 run fill -345 -45 -359 -345 -45 -357 air
execute if score killer.door.d3.state board matches 3 if score killer.door.d3.t board matches 20.. run fill -345 -45 -359 -345 -47 -357 air
execute if score killer.door.d3.state board matches 3 if score killer.door.d3.t board matches 20.. run scoreboard players set killer.door.d3.state board 0
execute if score killer.door.d3.state board matches 3 if score killer.door.d3.t board matches 20.. run scoreboard players set killer.door.d3.t board 0
execute if score killer.door.d3.state board matches 3 if score killer.door.d3.t board matches 20.. run scoreboard players set killer.door.d3.cd board 100
# ===== 4 号门 =====
execute if score killer.door.d4.cd board matches 1.. run scoreboard players remove killer.door.d4.cd board 1
# 关门：从上往下
execute if score killer.door.d4.state board matches 1 run scoreboard players add killer.door.d4.t board 1
execute if score killer.door.d4.state board matches 1 positioned -334 -47 -346 as @a[team=play.killer,gamemode=adventure,dx=2,dy=2,dz=0] at @s run function minecraft:killerever/died
execute if score killer.door.d4.state board matches 1 if score killer.door.d4.t board matches 1 run fill -334 -45 -346 -332 -45 -346 minecraft:iron_block
execute if score killer.door.d4.state board matches 1 if score killer.door.d4.t board matches 1 positioned -333 -46 -346 run playsound minecraft:block.iron_door.close player @a[distance=..24] ~ ~ ~ 1 1 1
execute if score killer.door.d4.state board matches 1 if score killer.door.d4.t board matches 7 run fill -334 -46 -346 -332 -46 -346 minecraft:iron_block
execute if score killer.door.d4.state board matches 1 if score killer.door.d4.t board matches 13 run fill -334 -47 -346 -332 -47 -346 minecraft:iron_block
execute if score killer.door.d4.state board matches 1 if score killer.door.d4.t board matches 13 positioned -333 -46 -346 run playsound minecraft:block.iron_trapdoor.close player @a[distance=..24] ~ ~ ~ 1 1 1
execute if score killer.door.d4.state board matches 1 if score killer.door.d4.t board matches 20.. run scoreboard players set killer.door.d4.state board 2
execute if score killer.door.d4.state board matches 1 if score killer.door.d4.t board matches 20.. run scoreboard players set killer.door.d4.t board 0
# 关闭 5 秒
execute if score killer.door.d4.state board matches 2 run scoreboard players add killer.door.d4.t board 1
execute if score killer.door.d4.state board matches 2 if score killer.door.d4.t board matches 100.. run scoreboard players set killer.door.d4.state board 3
execute if score killer.door.d4.state board matches 2 if score killer.door.d4.t board matches 100.. run scoreboard players set killer.door.d4.t board 0
# 开门：从下往上；t>=20 时兜底清空整个门面
execute if score killer.door.d4.state board matches 3 run scoreboard players add killer.door.d4.t board 1
execute if score killer.door.d4.state board matches 3 if score killer.door.d4.t board matches 1 positioned -333 -46 -346 run playsound minecraft:block.iron_door.open player @a[distance=..24] ~ ~ ~ 1 1 1
execute if score killer.door.d4.state board matches 3 if score killer.door.d4.t board matches 1 run fill -334 -47 -346 -332 -47 -346 air
execute if score killer.door.d4.state board matches 3 if score killer.door.d4.t board matches 7 run fill -334 -46 -346 -332 -46 -346 air
execute if score killer.door.d4.state board matches 3 if score killer.door.d4.t board matches 13 run fill -334 -45 -346 -332 -45 -346 air
execute if score killer.door.d4.state board matches 3 if score killer.door.d4.t board matches 20.. run fill -334 -45 -346 -332 -47 -346 air
execute if score killer.door.d4.state board matches 3 if score killer.door.d4.t board matches 20.. run scoreboard players set killer.door.d4.state board 0
execute if score killer.door.d4.state board matches 3 if score killer.door.d4.t board matches 20.. run scoreboard players set killer.door.d4.t board 0
execute if score killer.door.d4.state board matches 3 if score killer.door.d4.t board matches 20.. run scoreboard players set killer.door.d4.cd board 100
