##
## 密室杀手：地图重置（清理掉落物）
## start 里已经 forceload add；这里等区块加载后再清理，最后 forceload remove
##
# 游戏已经开始就不再清理，避免误删场上金锭
execute if score killer.state state matches 2 run schedule clear minecraft:killerever/maps/cleanup
execute if score killer.state state matches 2 run forceload remove -281 -394 -209 -303
execute if score killer.state state matches 2 run forceload remove -382 -407 -284 -309
execute if score killer.state state matches 2 run forceload remove -422 -581 -334 -432
execute if score killer.state state matches 2 run return 0

# 旧图角点加载检查
execute if score killer.map.now board matches 1 unless loaded -281 -61 -394 run schedule function minecraft:killerever/maps/cleanup 1s
execute if score killer.map.now board matches 1 unless loaded -209 -15 -303 run schedule function minecraft:killerever/maps/cleanup 1s
execute if score killer.map.now board matches 1 unless loaded -281 -61 -394 run return 0
execute if score killer.map.now board matches 1 unless loaded -209 -15 -303 run return 0
# 新图角点加载检查
execute if score killer.map.now board matches 2 unless loaded -382 -53 -407 run schedule function minecraft:killerever/maps/cleanup 1s
execute if score killer.map.now board matches 2 unless loaded -284 8 -309 run schedule function minecraft:killerever/maps/cleanup 1s
execute if score killer.map.now board matches 2 unless loaded -382 -53 -407 run return 0
execute if score killer.map.now board matches 2 unless loaded -284 8 -309 run return 0
# 雪山村庄角点加载检查
execute if score killer.map.now board matches 3 unless loaded -422 -48 -581 run schedule function minecraft:killerever/maps/cleanup 1s
execute if score killer.map.now board matches 3 unless loaded -334 23 -432 run schedule function minecraft:killerever/maps/cleanup 1s
execute if score killer.map.now board matches 3 unless loaded -422 -48 -581 run return 0
execute if score killer.map.now board matches 3 unless loaded -334 23 -432 run return 0

# 清理掉落物（框选整个区域）
execute if score killer.map.now board matches 1 in overworld positioned -281 -61 -394 run kill @e[type=item,dx=73,dy=47,dz=92]
execute if score killer.map.now board matches 2 in overworld positioned -382 -53 -407 run kill @e[type=item,dx=99,dy=62,dz=99]
execute if score killer.map.now board matches 3 in overworld positioned -422 -48 -581 run kill @e[type=item,dx=89,dy=72,dz=150]

# 清理投射物 / 换位标记 / 旧机制残留
kill @e[tag=killer.gun.bullet]
kill @e[tag=killer.gun.point]
kill @e[tag=killer.knife.fly]
kill @e[tag=killer.swap.pa]
kill @e[tag=killer.swap.pb]
kill @e[type=arrow,tag=killer.arrow]
kill @e[type=armor_stand,tag=killer.bow]

# 清理完移除临时 forceload
execute if score killer.map.now board matches 1 run forceload remove -281 -394 -209 -303
execute if score killer.map.now board matches 2 run forceload remove -382 -407 -284 -309
execute if score killer.map.now board matches 3 run forceload remove -422 -581 -334 -432
