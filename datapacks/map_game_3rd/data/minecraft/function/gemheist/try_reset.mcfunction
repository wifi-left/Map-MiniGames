## 宝石大劫案：确保场地区块已加载后再重置
execute in minecraft:overworld run forceload add 608 -400 736 -272
execute in minecraft:overworld if loaded 673 -55 -336 run return run function minecraft:gemheist/reset
schedule function minecraft:gemheist/try_reset 1s
