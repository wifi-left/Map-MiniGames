##
## 盲盒拍卖会：最终结算播报
##
function minecraft:auction/host/line {key:"settle",sound:"minecraft:entity.player.levelup",pitch:0.8}
schedule function minecraft:auction/host/settle_late 2s replace
