## 阳光守卫战调试：设置阶段 state（用法：/function sunward/debug/set_phase {phase:3}；2=准备 3=战斗）
$scoreboard players set sunward.state state $(phase)
$tellraw @s ["§a[调试] 阶段(state) 已设为 $(phase)"]
