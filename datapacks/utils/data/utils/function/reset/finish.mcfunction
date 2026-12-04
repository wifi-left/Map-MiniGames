# 公共重置 API：全部完成
scoreboard players set utils.reset.active state 0
scoreboard players set utils.reset.cd state 0
# 先跑地图自己的点位/标记（此时临时 forceload 还在）
execute if data storage utils:reset current.setup run function utils:reset/call_setup with storage utils:reset current
# 清理本次任务添加的 forceload；游玩区域由调用方在 on_finish 里重新 forceload
function utils:reset/forceload_remove_all
# 再跑整局收尾
execute if data storage utils:reset current.on_finish run function utils:reset/call_finish with storage utils:reset current
data remove storage utils:reset current
