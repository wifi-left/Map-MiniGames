##
## 盲盒拍卖会：结算延迟播报
##
execute unless score auction.state state matches 100 run return 0
function minecraft:auction/host/line {key:"settle_late",sound:"minecraft:block.note_block.bell",pitch:1}
