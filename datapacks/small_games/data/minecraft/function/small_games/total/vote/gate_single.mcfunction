## 普通/桌游模式：当前阶段是否允许跳过投票（返回 1 允许 / 0 不允许）
execute if score total.game_mode state matches 0 if score gametotal state matches 1..1000 run return 1
execute if score total.game_mode state matches 2 if score merchant.minigame state matches 1 if score gametotal state matches 1..1000 run return 1
return 0
