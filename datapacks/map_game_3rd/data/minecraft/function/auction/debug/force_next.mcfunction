##
## 盲盒拍卖会：调试——指定下一轮盲盒
## 用法：/function minecraft:auction/debug/force_next {cat:0,label:1,actual:2,idx:0}
## cat 0..4（食物/矿物/工具/战斗/杂项），label/actual 0..4（普通/稀有/史诗/传说/神话），idx 0..2
##
$data modify storage auction:state forced set value {cat:$(cat),label:$(label),actual:$(actual),idx:$(idx)}
$tellraw @s ["§a[拍卖会调试] 已指定下一轮盲盒：类别 #$(cat)，标签稀有度 #$(label)，实际稀有度 #$(actual)，物品序号 #$(idx)。"]
