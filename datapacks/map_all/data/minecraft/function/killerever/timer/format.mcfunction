##
## 密室杀手：查表得到两位数 mm / ss
## 调用：function minecraft:killerever/timer/format with storage killer:timer args
##
$data modify storage killer:timer fmt.m set from storage killer:timer min_str[$(min)]
$data modify storage killer:timer fmt.s set from storage killer:timer sec_str[$(sec)]
