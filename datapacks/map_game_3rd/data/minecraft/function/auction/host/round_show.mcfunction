##
## 盲盒拍卖会：每轮盲盒展示播报（宏，参数来自 storage auction:round）
##
$tellraw @a[team=auction] [{"text":"\n\n","color":"white"},{"nbt":"host_prefix","storage":"auction:config","interpret":true},{"text":"第 ","color":"white"},{"score":{"name":"auction.round","objective":"board"},"color":"yellow"},{"text":" 轮盲盒登场！\n","color":"white"},{"text":"类别线索：","color":"gray","bold":true},{"text":"$(cat_name)","color":"$(cat_color)"},{"text":"  |  ","color":"dark_gray"},{"text":"稀有度标签：","color":"gray","bold":true},{"text":"$(label_name)","color":"$(label_color)"},{"text":"\n随时可右键举牌加价！\n","color":"white"},{"text":"10 秒无人加价即定音。\n\n","color":"gray"}]
execute in minecraft:overworld run playsound minecraft:block.note_block.chime player @a[team=auction] -452 -59 389 1 1.2 1
