##
## 阳光守卫战：发放防守方阳光奖励（#sunward.sunreward temp）
## 地雷爆炸期间（#sunward.mineactive temp=1）限制单次爆炸总阳光不超过地雷最新价格的 80%
##
scoreboard players operation #sunward.pay temp = #sunward.sunreward temp
execute if score #sunward.mineactive temp matches 1 if score #sunward.pay temp > #sunward.minebudget temp run scoreboard players operation #sunward.pay temp = #sunward.minebudget temp
execute if score #sunward.mineactive temp matches 1 run scoreboard players operation #sunward.minebudget temp -= #sunward.pay temp
execute if score #sunward.pay temp matches 1.. run scoreboard players operation sunward.sun state += #sunward.pay temp
