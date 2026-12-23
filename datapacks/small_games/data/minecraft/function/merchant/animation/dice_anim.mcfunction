## 商贾传奇：骰子展示实体摇动帧（8 方向旋转 + 弹跳）
scoreboard players operation merchant.roll.rot board = merchant.roll.time board
scoreboard players operation merchant.roll.rot board %= merchant.roll.m8 board
execute if score merchant.roll.rot board matches 0 run data merge entity @s {transformation:{left_rotation:[0f,0f,0f,1f],translation:[0f,0.05f,0f]}}
execute if score merchant.roll.rot board matches 1 run data merge entity @s {transformation:{left_rotation:[0f,0.382683f,0f,0.92388f],translation:[0f,0.2f,0f]}}
execute if score merchant.roll.rot board matches 2 run data merge entity @s {transformation:{left_rotation:[0f,0.707107f,0f,0.707107f],translation:[0f,0.32f,0f]}}
execute if score merchant.roll.rot board matches 3 run data merge entity @s {transformation:{left_rotation:[0f,0.92388f,0f,0.382683f],translation:[0f,0.2f,0f]}}
execute if score merchant.roll.rot board matches 4 run data merge entity @s {transformation:{left_rotation:[0f,1f,0f,0f],translation:[0f,0.05f,0f]}}
execute if score merchant.roll.rot board matches 5 run data merge entity @s {transformation:{left_rotation:[0f,0.92388f,0f,-0.382683f],translation:[0f,-0.08f,0f]}}
execute if score merchant.roll.rot board matches 6 run data merge entity @s {transformation:{left_rotation:[0f,0.707107f,0f,-0.707107f],translation:[0f,-0.12f,0f]}}
execute if score merchant.roll.rot board matches 7 run data merge entity @s {transformation:{left_rotation:[0f,0.382683f,0f,-0.92388f],translation:[0f,-0.08f,0f]}}
