# 公共重置 API：当前阶段完成
# 复制阶段（phase 6）完成 → 撤掉最后组条带 forceload，加载完整目标粘贴区等待 setup
execute if score utils.reset.phase state matches 6 run function utils:reset/copy_clone_done
execute if score utils.reset.phase state matches 6 run return 0
# 目标粘贴区加载完成（phase 7）→ 收尾
execute if score utils.reset.phase state matches 7.. run function utils:reset/finish
execute if score utils.reset.phase state matches 7.. run return 0

# 下一个清场盒子
scoreboard players add utils.reset.phase state 1
scoreboard players add utils.reset.big_now state 1
function utils:reset/init_phase
# 空盒子不刷新进度显示
execute if score utils.reset.total state matches 1.. if data storage utils:reset current.on_step run function utils:reset/call_on_step with storage utils:reset current
