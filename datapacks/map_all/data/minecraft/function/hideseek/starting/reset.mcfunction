##
## 躲猫猫：本局清理（开局前 / 结束后各跑一次）
## 1) 给本图 play_rect 加 forceload，保证节点与实体所在区块加载
## 2) 所有节点方块重置为 lit=false
## 3) 清掉上一局残留的伪装 / 诱饵 / 弹道
##
function hideseek/config/forceload_on
function hideseek/node/reset_blocks
kill @e[tag=hide.animals,type=!player]
kill @e[tag=hide.ray]
execute as @a[team=hide.play.hun] run function gun:cleanup/owner
kill @e[tag=hide.node_glow]
function hideseek/config/cleanup_items
function hideseek/supply/clear_all
