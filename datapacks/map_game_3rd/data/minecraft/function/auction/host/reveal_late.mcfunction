##
## 盲盒拍卖会：错误包装延迟播报
##
execute unless score auction.state state matches 4 run return 0
execute unless data storage auction:round {miswrap:1} run return 0
function minecraft:auction/host/line {key:"miswrap_late",sound:"minecraft:entity.villager.no",pitch:0.8}
