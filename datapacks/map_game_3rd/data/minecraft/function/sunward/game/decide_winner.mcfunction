##
## 阳光守卫战：两轮结束后判定胜负（0=平局 1=红队 2=蓝队）
## 规则：
##   1) 比较两队各自防守轮的核心剩余血量（第 1 轮红队防守 r1.defhp；第 2 轮蓝队防守 r2.defhp），高者胜
##   2) 若相等：比较两队进攻轮对敌方核心造成的累计伤害（红队进攻在 r2.dmg；蓝队进攻在 r1.dmg），高者胜
##   3) 若仍相等：若双方均击破核心（剩余血量为 0 且用时 > 0），比较破核心用时（更短者胜）
##   4) 仍相同：平局
##
scoreboard players set sunward.winner board 0

# 主规则：防守轮核心剩余血量
execute if score sunward.r1.defhp board > sunward.r2.defhp board run scoreboard players set sunward.winner board 1
execute if score sunward.r2.defhp board > sunward.r1.defhp board run scoreboard players set sunward.winner board 2

# 次规则：进攻轮对核心造成的伤害
execute if score sunward.r1.defhp board = sunward.r2.defhp board if score sunward.r2.dmg board > sunward.r1.dmg board run scoreboard players set sunward.winner board 1
execute if score sunward.r1.defhp board = sunward.r2.defhp board if score sunward.r1.dmg board > sunward.r2.dmg board run scoreboard players set sunward.winner board 2

# 第三规则：双方都击破核心时比较破核心用时（更短者胜）
execute if score sunward.winner board matches 0 if score sunward.r1.break board matches 1.. if score sunward.r2.break board matches 1.. if score sunward.r2.break board < sunward.r1.break board run scoreboard players set sunward.winner board 1
execute if score sunward.winner board matches 0 if score sunward.r1.break board matches 1.. if score sunward.r2.break board matches 1.. if score sunward.r1.break board < sunward.r2.break board run scoreboard players set sunward.winner board 2
