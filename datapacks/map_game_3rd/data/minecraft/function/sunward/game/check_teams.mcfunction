##
## 阳光守卫战：参与者队伍完整性检查（仅准备/战斗阶段）
## 只剩一队或全员离场时提前结束整场，由 over/over 判定剩余一方获胜并走完整派对结算/返回流程
##
execute unless score sunward.state state matches 2..3 run return 0
execute unless entity @a[tag=sunward.play,tag=sunward.red] run return run function minecraft:sunward/over/over
execute unless entity @a[tag=sunward.play,tag=sunward.blue] run return run function minecraft:sunward/over/over
