##
## 幽匿潜行：9 个固定尖啸体检测点（枚举实现，累计次数记录在 board 计分板）
##
# 检测点 0：(-340, -43, 200)
execute unless block -340 -43 200 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.0 board 0
execute if block -340 -43 200 minecraft:sculk_shrieker[shrieking=true] unless score sculk.sh.on.0 board matches 1 if score sculk.wd.0 board matches ..0 run scoreboard players add sculk.sh.0 board 1
execute if block -340 -43 200 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.0 board 1
execute if score sculk.sh.0 board > sculk.cfg.warden_need board run function minecraft:sculk/warden/spawn_p0
# 检测点 1：(-398, -47, 227)
execute unless block -398 -47 227 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.1 board 0
execute if block -398 -47 227 minecraft:sculk_shrieker[shrieking=true] unless score sculk.sh.on.1 board matches 1 if score sculk.wd.1 board matches ..0 run scoreboard players add sculk.sh.1 board 1
execute if block -398 -47 227 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.1 board 1
execute if score sculk.sh.1 board > sculk.cfg.warden_need board run function minecraft:sculk/warden/spawn_p1
# 检测点 2：(-380, -47, 212)
execute unless block -380 -47 212 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.2 board 0
execute if block -380 -47 212 minecraft:sculk_shrieker[shrieking=true] unless score sculk.sh.on.2 board matches 1 if score sculk.wd.2 board matches ..0 run scoreboard players add sculk.sh.2 board 1
execute if block -380 -47 212 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.2 board 1
execute if score sculk.sh.2 board > sculk.cfg.warden_need board run function minecraft:sculk/warden/spawn_p2
# 检测点 3：(-331, -47, 241)
execute unless block -331 -47 241 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.3 board 0
execute if block -331 -47 241 minecraft:sculk_shrieker[shrieking=true] unless score sculk.sh.on.3 board matches 1 if score sculk.wd.3 board matches ..0 run scoreboard players add sculk.sh.3 board 1
execute if block -331 -47 241 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.3 board 1
execute if score sculk.sh.3 board > sculk.cfg.warden_need board run function minecraft:sculk/warden/spawn_p3
# 检测点 4：(-329, -47, 314)
execute unless block -329 -47 314 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.4 board 0
execute if block -329 -47 314 minecraft:sculk_shrieker[shrieking=true] unless score sculk.sh.on.4 board matches 1 if score sculk.wd.4 board matches ..0 run scoreboard players add sculk.sh.4 board 1
execute if block -329 -47 314 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.4 board 1
execute if score sculk.sh.4 board > sculk.cfg.warden_need board run function minecraft:sculk/warden/spawn_p4
# 检测点 5：(-339, -46, 329)
execute unless block -339 -46 329 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.5 board 0
execute if block -339 -46 329 minecraft:sculk_shrieker[shrieking=true] unless score sculk.sh.on.5 board matches 1 if score sculk.wd.5 board matches ..0 run scoreboard players add sculk.sh.5 board 1
execute if block -339 -46 329 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.5 board 1
execute if score sculk.sh.5 board > sculk.cfg.warden_need board run function minecraft:sculk/warden/spawn_p5
# 检测点 6：(-379, -46, 319)
execute unless block -379 -46 319 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.6 board 0
execute if block -379 -46 319 minecraft:sculk_shrieker[shrieking=true] unless score sculk.sh.on.6 board matches 1 if score sculk.wd.6 board matches ..0 run scoreboard players add sculk.sh.6 board 1
execute if block -379 -46 319 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.6 board 1
execute if score sculk.sh.6 board > sculk.cfg.warden_need board run function minecraft:sculk/warden/spawn_p6
# 检测点 7：(-365, -37, 262)
execute unless block -365 -37 262 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.7 board 0
execute if block -365 -37 262 minecraft:sculk_shrieker[shrieking=true] unless score sculk.sh.on.7 board matches 1 if score sculk.wd.7 board matches ..0 run scoreboard players add sculk.sh.7 board 1
execute if block -365 -37 262 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.7 board 1
execute if score sculk.sh.7 board > sculk.cfg.warden_need board run function minecraft:sculk/warden/spawn_p7
# 检测点 8：(-348, -46, 262)
execute unless block -348 -46 262 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.8 board 0
execute if block -348 -46 262 minecraft:sculk_shrieker[shrieking=true] unless score sculk.sh.on.8 board matches 1 if score sculk.wd.8 board matches ..0 run scoreboard players add sculk.sh.8 board 1
execute if block -348 -46 262 minecraft:sculk_shrieker[shrieking=true] run scoreboard players set sculk.sh.on.8 board 1
execute if score sculk.sh.8 board > sculk.cfg.warden_need board run function minecraft:sculk/warden/spawn_p8
