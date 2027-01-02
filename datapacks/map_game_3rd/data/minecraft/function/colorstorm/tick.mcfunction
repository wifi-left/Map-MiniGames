## 色彩风暴：每 tick 逻辑（由 map_main/main 在 colorstorm.state 1.. 时调用）
## 当前队伍已无玩家（跳过/全部离场）时立即走正常结算流程
execute if score colorstorm.state state matches 1..99 unless entity @a[team=colorstorm] run function minecraft:colorstorm/over/over
execute if score colorstorm.state state matches 2..99 run function minecraft:colorstorm/game_tick
