##
## 工坊大师：清空当前工坊（相对最小角）的工作站容器、篝火与玩家自用箱
## 锚点在单间工坊最小角 (-553-23c,-57,405+23r)
##
# 酿造台 (-516,-53,407) 与 (-523,-52,416)
data merge block ~14 ~4 ~2 {Items:[],BrewTime:0,Fuel:0,total_brew_time:0,total_fuel:0}
data merge block ~7 ~5 ~11 {Items:[],BrewTime:0,Fuel:0,total_brew_time:0,total_fuel:0}
# 熔炉 (-523,-53,412) 与 (-519,-47,416)
data merge block ~7 ~4 ~7 {Items:[],lit_time_remaining:0,cooking_time_spent:0,cooking_total_time:0,lit_total_time:0}
data merge block ~11 ~10 ~11 {Items:[],lit_time_remaining:0,cooking_time_spent:0,cooking_total_time:0,lit_total_time:0}
# 高炉 (-523,-52,412) 与 (-519,-49,416)
data merge block ~7 ~5 ~7 {Items:[],lit_time_remaining:0,cooking_time_spent:0,cooking_total_time:0,lit_total_time:0}
data merge block ~11 ~8 ~11 {Items:[],lit_time_remaining:0,cooking_time_spent:0,cooking_total_time:0,lit_total_time:0}
# 烟熏炉 (-523,-52,413) 与 (-519,-48,416)
data merge block ~7 ~5 ~8 {Items:[],lit_time_remaining:0,cooking_time_spent:0,cooking_total_time:0,lit_total_time:0}
data merge block ~11 ~9 ~11 {Items:[],lit_time_remaining:0,cooking_time_spent:0,cooking_total_time:0,lit_total_time:0}
# 篝火 (-520,-53,419) 与上层篝火 (-519,-45,416)
data merge block ~10 ~4 ~14 {Items:[],CookingTimes:[I;0,0,0,0],CookingTotalTimes:[I;0,0,0,0]}
data merge block ~11 ~12 ~11 {Items:[],CookingTimes:[I;0,0,0,0],CookingTotalTimes:[I;0,0,0,0]}
# 玩家自用箱 (-519,-52,415)~(-519,-53,416)
data merge block ~11 ~5 ~10 {Items:[]}
data merge block ~11 ~5 ~11 {Items:[]}
data merge block ~11 ~4 ~10 {Items:[]}
data merge block ~11 ~4 ~11 {Items:[]}
