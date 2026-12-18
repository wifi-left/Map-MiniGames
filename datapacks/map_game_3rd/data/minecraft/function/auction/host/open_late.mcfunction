##
## 盲盒拍卖会：开场延迟播报（规则说明）
##
execute unless score auction.state state matches 2..3 run return 0
function minecraft:auction/host/line {key:"open_late",sound:"minecraft:block.note_block.bell",pitch:1}
