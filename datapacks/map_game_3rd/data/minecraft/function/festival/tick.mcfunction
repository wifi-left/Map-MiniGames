##
## 节日游戏：每 tick 逻辑（由 map_main/main 在 festival.state 1.. 时调用）
##
execute unless score festival.state state matches 1..100 run return 0

# 准备/对局阶段无参与者：提前结算
execute if score festival.state state matches 2..3 unless entity @a[tag=festival.play] run return run function minecraft:festival/over/over

# 仅对局进行中（状态 3）执行玩法逻辑
execute unless score festival.state state matches 3 run return 0

# 春节·红包雨：掉落物拾取/消失 + 生成节奏
execute if score festival.mode board matches 0 run function minecraft:festival/redpacket/tick

# 元旦·烟花大战：弩与烟花火箭自动补发 + 存活统计
execute if score festival.mode board matches 1 run function minecraft:festival/firework/tick
