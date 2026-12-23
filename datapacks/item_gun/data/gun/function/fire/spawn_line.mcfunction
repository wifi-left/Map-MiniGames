# 直线弹：单枚弹丸（命中首个目标后移除；pierce 行为由 marker profile 决定）
# 调用方需已设置执行位置/朝向（物品入口在 dispatch 中设置，API 入口使用调用方上下文）
function gun:fire/spawn_pellet
tag @e[tag=gun.new,type=marker] remove gun.new
return 1
