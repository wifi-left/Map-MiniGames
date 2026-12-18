##
## 盲盒拍卖会：播报一条拍卖师台词（宏，参数来自 storage auction:host）
## 需要字段：msg / color / sound / pitch
##
$tellraw @a[team=auction] [{"text":"\n","color":"white"},{"nbt":"host_prefix","storage":"auction:config","interpret":true},{"text":"$(msg)\n","color":"$(color)"}]
$execute in minecraft:overworld run playsound $(sound) player @a[team=auction] -452 -59 389 1 $(pitch) 1
