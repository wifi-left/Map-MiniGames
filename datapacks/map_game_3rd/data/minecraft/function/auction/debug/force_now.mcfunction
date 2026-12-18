##
## 盲盒拍卖会：调试——立即替换当前轮盲盒
## 用法：/function minecraft:auction/debug/force_now {cat:0,label:1,actual:2,idx:0}
##
$data modify storage auction:state forced set value {cat:$(cat),label:$(label),actual:$(actual),idx:$(idx)}
execute if score auction.state state matches 3 run return run function minecraft:auction/debug/force_apply
tellraw @s ["§c当前不在竞价阶段（state=3），强制参数已保留给下一轮。"]
