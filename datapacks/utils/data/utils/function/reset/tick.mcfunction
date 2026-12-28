# 公共重置 API：每 tick 由调用方驱动
# 调用方在 tick.mcfunction 里写：
#   execute if score utils.reset.active state matches 1 run function utils:reset/tick
execute unless score utils.reset.active state matches 1 run return 0

# 等待区块加载
execute if score utils.reset.ready state matches 0 run function utils:reset/check_loaded
execute if score utils.reset.ready state matches 0 run return 0

# 可配置节奏：每批间隔 bw.reset.interval state 个 tick
execute if score utils.reset.cd state matches 1.. run scoreboard players remove utils.reset.cd state 1
execute if score utils.reset.cd state matches 1.. run return 0

# 当前阶段完成 → 切换阶段或收尾
execute if score utils.reset.done state >= utils.reset.total state run function utils:reset/phase_done
execute unless score utils.reset.active state matches 1 run return 0
# 阶段切换可能更换了 forceload 区域，需要重新等待新区域加载
execute if score utils.reset.ready state matches 0 run return 0
execute if score utils.reset.done state >= utils.reset.total state run return 0

# 复制阶段当前分组的所有层已完成：撤掉本组条带 forceload，加载下一组
execute if score utils.reset.phase state matches 6 if score utils.reset.copy_layer state >= utils.reset.copy_dy state run function utils:reset/copy_next_group
execute unless score utils.reset.active state matches 1 run return 0
execute if score utils.reset.ready state matches 0 run return 0
execute if score utils.reset.phase state matches 6 if score utils.reset.copy_layer state >= utils.reset.copy_dy state run return 0

# 执行一批：阶段 0..5 清场，阶段 6 复制
execute if score utils.reset.phase state matches 0..5 run function utils:reset/step_clear
execute if score utils.reset.phase state matches 6 run function utils:reset/step_copy

# 推进进度
scoreboard players add utils.reset.done state 1
scoreboard players operation utils.reset.cd state = utils.reset.interval state

# 刷新进度显示
execute if data storage utils:reset current.on_step run function utils:reset/call_on_step with storage utils:reset current
