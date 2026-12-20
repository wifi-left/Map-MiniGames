##
## 兽圈争霸：确保场地区块已加载后再重置
##
execute in minecraft:overworld run forceload add -575 529 -502 633
execute in minecraft:overworld if loaded -538 -58 615 run return run function minecraft:ranch/reset
schedule function minecraft:ranch/try_reset 1s replace
