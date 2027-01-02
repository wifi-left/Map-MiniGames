## 你宁愿模式 B 组：当前阶段是否允许跳过投票（返回 1 允许 / 0 不允许）
execute unless score total.game_mode state matches 1 run return 0
execute unless score gametotal state matches 5 run return 0
execute unless score total.b.hastarted board matches 0..1 run return 0
return 1
