##
## 抢尾巴：每 tick 逻辑（由 map_main/main 在 tail_tag.state 1.. 时调用）
##
execute unless score tail_tag.state state matches 1..100 run return 0

# 准备阶段（状态 2）参与者全部离场/掉线：提前结算
execute if score tail_tag.state state matches 2 unless entity @a[team=tail_tag] run return run function minecraft:tail_tag/over/over

# 仅对局进行中（状态 3..99）执行玩法逻辑
execute unless score tail_tag.state state matches 3..99 run return 0

# 全员离场或无参与者：直接结算
execute unless entity @a[team=tail_tag] run return run function minecraft:tail_tag/over/over

# 保护期倒计时（每 tick 递减，40 刻 = 2 秒）
execute as @a[team=tail_tag,tag=tail_tag.prot] run function minecraft:tail_tag/combat/prot_tick

# 攻击抢尾巴结算（进度只打标记，本 tick 统一转移尾巴）
execute as @a[team=tail_tag,tag=tail_tag.hit.atk] at @s run function minecraft:tail_tag/combat/attack
tag @a[team=tail_tag] remove tail_tag.hit.atk
tag @a[team=tail_tag] remove tail_tag.hit.vic
tag @a[team=tail_tag] remove tail_tag.hit.choose

# 至少保留 1 条尾巴（唯一持尾者离场/掉线时的兜底）
execute unless entity @a[team=tail_tag,gamemode=adventure,tag=tail_tag.has] run function minecraft:tail_tag/tail/ensure_one

# 尾巴粒子尾迹（按玩家颜色区分）
execute as @a[team=tail_tag,gamemode=adventure,tag=tail_tag.has] at @s positioned ^ ^ ^-0.35 run function minecraft:tail_tag/fx/tail
