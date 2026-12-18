##
## 盲盒拍卖会：按配置键播报静态台词（宏）
## 调用示例：function minecraft:auction/host/line {key:"open",sound:"minecraft:entity.villager.ambient",pitch:0.9}
##
$data modify storage auction:host msg set from storage auction:config host.$(key)
data modify storage auction:host color set value "white"
$data modify storage auction:host sound set value "$(sound)"
$data modify storage auction:host pitch set value $(pitch)
function minecraft:auction/host/emit with storage auction:host
