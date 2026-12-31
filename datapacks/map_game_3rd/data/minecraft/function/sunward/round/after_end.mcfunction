##
## 阳光守卫战：本轮失败提示停留 5 秒后 → 进入下一轮（第 1 轮）或整场结算（第 2 轮）
##
execute unless score sunward.state state matches 4 run return 0
execute if score sunward.round board matches 1 run return run function minecraft:sunward/round/next
execute if score sunward.round board matches 2 run return run function minecraft:sunward/over/over
