##
## 躲猫猫：本局结束（先进入 5 秒结算总结，再由 gameover/tp 回大厅）
##
scoreboard players set hide.state state 0

# 结算总结（节点 / 存活 / 双方贡献 / 被转化名单）
function hideseek/gameover/summary

# 冻结为旁观，保持最终画面；5 秒后统一回大厅
gamemode spectator @a[team=hide.play.ani]
gamemode spectator @a[team=hide.play.hun]
gamemode spectator @a[team=hide.wait]

# 只清理本局参与者（此时仍在 hide.play.*，不会动大厅其他玩家）
execute as @a[team=hide.play.ani] run function hideseek/cleanup_player_item
execute as @a[team=hide.play.hun] run function hideseek/cleanup_player_item
# 清理本局猎人发射的引擎弹丸（魔法箭瞬时弹一般已自行清理，这里做兜底）
execute as @a[team=hide.play.hun] run function gun:cleanup/owner
# 清掉 70% 高亮的节点轮廓
kill @e[tag=hide.node_glow]
# 只清理本图 play_rect 内的掉落物/箭/雪球/药水/经验球
function hideseek/config/cleanup_items

schedule function hideseek/gameover/tp 5s replace
