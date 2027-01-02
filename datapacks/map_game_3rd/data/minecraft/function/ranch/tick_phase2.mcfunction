##
## 兽圈争霸：阶段二每 tick 逻辑
##
# 双方玩家均已离场/掉线或被跳局移出 play 队伍时按当前存活怪物立即结算（避免卡局）
execute unless entity @a[team=ranch.red] unless entity @a[team=ranch.blue] run return run function minecraft:ranch/over/force

# 越界怪物拉回对应队伍释放点
function minecraft:ranch/bounds/check_arena

# 清理竞技场掉落物
function minecraft:ranch/cleanup/kill_arena_items

# 定时挑拨对立怪物（同时清理对玩家的仇恨记录，玩家安全观战）
execute if score ranch.provoke.t board matches 1.. run scoreboard players remove ranch.provoke.t board 1
execute if score ranch.provoke.t board matches ..0 run function minecraft:ranch/phase2/provoke_all

# 结束判定（仅一方存活、同归于尽或超时）
function minecraft:ranch/phase2/check_over
