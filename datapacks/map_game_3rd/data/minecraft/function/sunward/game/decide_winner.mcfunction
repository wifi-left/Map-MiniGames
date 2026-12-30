##
## 阳光守卫战：两轮结束后判定胜负（0=平局 1=红队 2=蓝队）
## 规则：
##   1) 比较两队各自防守轮的核心剩余血量（第 1 轮红队防守 r1.defhp；第 2 轮蓝队防守 r2.defhp），高者胜
##   2) 若双方核心均被打爆（r1.defhp 与 r2.defhp 均为 0）：直接比较破核心用时（更短者胜），用时相同判平局
##      （蓝队破核用时 r1.break vs 红队破核用时 r2.break；此时不比毛伤害，避免修复治疗量干扰破核效率）
##   3) 若双方都未破核且剩余血量相同：比较进攻累计伤害（蓝队 r1.dmg vs 红队 r2.dmg），高者胜，仍相同平局
##   同时写入 sunward.reason（1=剩余血量更高 2=均破核用时更短 3=未破核同血量比伤害 4=一方离场提前结束 0=平局）
##
scoreboard players set sunward.winner board 0
scoreboard players set sunward.reason board 0

# ① 主规则：防守轮核心剩余血量
execute if score sunward.r1.defhp board > sunward.r2.defhp board run scoreboard players set sunward.winner board 1
execute if score sunward.r2.defhp board > sunward.r1.defhp board run scoreboard players set sunward.winner board 2
execute if score sunward.winner board matches 1.. run scoreboard players set sunward.reason board 1

# ② 双方均破核：直接比破核用时，短者胜；若仍为平局且双方均破核则直接返回（不进入伤害比较）
execute if score sunward.winner board matches 0 if score sunward.r1.defhp board matches 0 if score sunward.r2.defhp board matches 0 if score sunward.r2.break board < sunward.r1.break board run scoreboard players set sunward.winner board 1
execute if score sunward.winner board matches 0 if score sunward.r1.defhp board matches 0 if score sunward.r2.defhp board matches 0 if score sunward.r1.break board < sunward.r2.break board run scoreboard players set sunward.winner board 2
execute if score sunward.winner board matches 1.. if score sunward.reason board matches 0 run scoreboard players set sunward.reason board 2
execute if score sunward.reason board matches 0 if score sunward.r1.defhp board matches 0 if score sunward.r2.defhp board matches 0 run return 0

# ③ 双方都未破核且剩余血量相同：比进攻累计伤害
execute if score sunward.winner board matches 0 if score sunward.r2.dmg board > sunward.r1.dmg board run scoreboard players set sunward.winner board 1
execute if score sunward.winner board matches 0 if score sunward.r1.dmg board > sunward.r2.dmg board run scoreboard players set sunward.winner board 2
execute if score sunward.winner board matches 1.. if score sunward.reason board matches 0 run scoreboard players set sunward.reason board 3
