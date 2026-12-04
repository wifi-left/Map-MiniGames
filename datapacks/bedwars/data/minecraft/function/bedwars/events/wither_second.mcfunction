# 最终对决凋灵：每秒检查一次仇恨，只在「当前目标失效」时改锁最近的敌对玩家
#
# 不用 /damage 的原因：0 伤害不会触发受击记录，而且受击会给凋灵附带破坏方块、侧头计数等副作用。
# 26.3 的 LivingEntity 会把 last_hurt_by_mob / ticks_since_last_hurt_by_mob 存进 NBT，
# 而 /data modify entity 会整份 NBT 重新 load，等于可以直接改写「最近被谁打了」：
#   下一 tick 原生 HurtByTargetGoal 会把 last_hurt_by_mob 设成 getTarget()
#   主头和移动都会追这个目标，全程不造成伤害
#
# 有效目标 = 目标仍然存在 + 冒险模式玩家（tag=bw.play）+ 不是本队 + 距离 <= 40
#   40 = 凋灵的 follow_range；超出后原生 TargetGoal 本来也会清掉目标
#   距离用执行位置（凋灵）算，on target 不会改变执行位置
#
# 同队保护由原生逻辑负责：TargetGoal.canContinueToUse 和 TargetingConditions
# 都会检查 isAlliedTo（计分板队伍），所以凋灵不会主动打本队队友
#
# 状态放在凋灵自己的 data.bw.wt 里（1 = 当前目标仍有效，0 = 需要重新锁定），
# 不再占用计分板条目

# ① 检查当前目标是否仍有效
#    没有目标时 on target 会直接失败，store success 会把 data.bw.wt 写成 0
execute as @e[type=wither,tag=bw.entity,team=bw.blue] at @s store success entity @s data.bw.wt byte 1 run execute on target if entity @s[tag=bw.play,gamemode=adventure,team=!bw.blue,distance=..40]
execute as @e[type=wither,tag=bw.entity,team=bw.red] at @s store success entity @s data.bw.wt byte 1 run execute on target if entity @s[tag=bw.play,gamemode=adventure,team=!bw.red,distance=..40]
execute as @e[type=wither,tag=bw.entity,team=bw.yellow] at @s store success entity @s data.bw.wt byte 1 run execute on target if entity @s[tag=bw.play,gamemode=adventure,team=!bw.yellow,distance=..40]
execute as @e[type=wither,tag=bw.entity,team=bw.orange] at @s store success entity @s data.bw.wt byte 1 run execute on target if entity @s[tag=bw.play,gamemode=adventure,team=!bw.orange,distance=..40]
execute as @e[type=wither,tag=bw.entity,team=bw.black] at @s store success entity @s data.bw.wt byte 1 run execute on target if entity @s[tag=bw.play,gamemode=adventure,team=!bw.black,distance=..40]
execute as @e[type=wither,tag=bw.entity,team=bw.white] at @s store success entity @s data.bw.wt byte 1 run execute on target if entity @s[tag=bw.play,gamemode=adventure,team=!bw.white,distance=..40]
execute as @e[type=wither,tag=bw.entity,team=bw.pink] at @s store success entity @s data.bw.wt byte 1 run execute on target if entity @s[tag=bw.play,gamemode=adventure,team=!bw.pink,distance=..40]
execute as @e[type=wither,tag=bw.entity,team=bw.green] at @s store success entity @s data.bw.wt byte 1 run execute on target if entity @s[tag=bw.play,gamemode=adventure,team=!bw.green,distance=..40]

# ② 目标失效 → 把「最近被谁打了」改写成最近的敌对玩家
#    ticks_since_last_hurt_by_mob = 0，让 HurtByTargetGoal 认为这是一次刚发生的受击
#    附近没有敌对玩家时 if entity 不成立，不修改
execute as @e[type=wither,tag=bw.entity,team=bw.blue,nbt={data:{bw:{wt:0b}}}] at @s if entity @a[tag=bw.play,gamemode=adventure,team=!bw.blue,distance=..40,sort=nearest,limit=1] run data modify entity @s last_hurt_by_mob set from entity @a[tag=bw.play,gamemode=adventure,team=!bw.blue,distance=..40,sort=nearest,limit=1] UUID
execute as @e[type=wither,tag=bw.entity,team=bw.blue,nbt={data:{bw:{wt:0b}}}] at @s if entity @a[tag=bw.play,gamemode=adventure,team=!bw.blue,distance=..40,sort=nearest,limit=1] run data modify entity @s ticks_since_last_hurt_by_mob set value 0

execute as @e[type=wither,tag=bw.entity,team=bw.red,nbt={data:{bw:{wt:0b}}}] at @s if entity @a[tag=bw.play,gamemode=adventure,team=!bw.red,distance=..40,sort=nearest,limit=1] run data modify entity @s last_hurt_by_mob set from entity @a[tag=bw.play,gamemode=adventure,team=!bw.red,distance=..40,sort=nearest,limit=1] UUID
execute as @e[type=wither,tag=bw.entity,team=bw.red,nbt={data:{bw:{wt:0b}}}] at @s if entity @a[tag=bw.play,gamemode=adventure,team=!bw.red,distance=..40,sort=nearest,limit=1] run data modify entity @s ticks_since_last_hurt_by_mob set value 0

execute as @e[type=wither,tag=bw.entity,team=bw.yellow,nbt={data:{bw:{wt:0b}}}] at @s if entity @a[tag=bw.play,gamemode=adventure,team=!bw.yellow,distance=..40,sort=nearest,limit=1] run data modify entity @s last_hurt_by_mob set from entity @a[tag=bw.play,gamemode=adventure,team=!bw.yellow,distance=..40,sort=nearest,limit=1] UUID
execute as @e[type=wither,tag=bw.entity,team=bw.orange,nbt={data:{bw:{wt:0b}}}] at @s if entity @a[tag=bw.play,gamemode=adventure,team=!bw.orange,distance=..40,sort=nearest,limit=1] run data modify entity @s last_hurt_by_mob set from entity @a[tag=bw.play,gamemode=adventure,team=!bw.orange,distance=..40,sort=nearest,limit=1] UUID
execute as @e[type=wither,tag=bw.entity,team=bw.black,nbt={data:{bw:{wt:0b}}}] at @s if entity @a[tag=bw.play,gamemode=adventure,team=!bw.black,distance=..40,sort=nearest,limit=1] run data modify entity @s last_hurt_by_mob set from entity @a[tag=bw.play,gamemode=adventure,team=!bw.black,distance=..40,sort=nearest,limit=1] UUID
execute as @e[type=wither,tag=bw.entity,team=bw.white,nbt={data:{bw:{wt:0b}}}] at @s if entity @a[tag=bw.play,gamemode=adventure,team=!bw.white,distance=..40,sort=nearest,limit=1] run data modify entity @s last_hurt_by_mob set from entity @a[tag=bw.play,gamemode=adventure,team=!bw.white,distance=..40,sort=nearest,limit=1] UUID
execute as @e[type=wither,tag=bw.entity,team=bw.pink,nbt={data:{bw:{wt:0b}}}] at @s if entity @a[tag=bw.play,gamemode=adventure,team=!bw.pink,distance=..40,sort=nearest,limit=1] run data modify entity @s last_hurt_by_mob set from entity @a[tag=bw.play,gamemode=adventure,team=!bw.pink,distance=..40,sort=nearest,limit=1] UUID
execute as @e[type=wither,tag=bw.entity,team=bw.yellow,nbt={data:{bw:{wt:0b}}}] at @s if entity @a[tag=bw.play,gamemode=adventure,team=!bw.yellow,distance=..40,sort=nearest,limit=1] run data modify entity @s ticks_since_last_hurt_by_mob set value 0
execute as @e[type=wither,tag=bw.entity,team=bw.orange,nbt={data:{bw:{wt:0b}}}] at @s if entity @a[tag=bw.play,gamemode=adventure,team=!bw.orange,distance=..40,sort=nearest,limit=1] run data modify entity @s ticks_since_last_hurt_by_mob set value 0
execute as @e[type=wither,tag=bw.entity,team=bw.black,nbt={data:{bw:{wt:0b}}}] at @s if entity @a[tag=bw.play,gamemode=adventure,team=!bw.black,distance=..40,sort=nearest,limit=1] run data modify entity @s ticks_since_last_hurt_by_mob set value 0
execute as @e[type=wither,tag=bw.entity,team=bw.white,nbt={data:{bw:{wt:0b}}}] at @s if entity @a[tag=bw.play,gamemode=adventure,team=!bw.white,distance=..40,sort=nearest,limit=1] run data modify entity @s ticks_since_last_hurt_by_mob set value 0
execute as @e[type=wither,tag=bw.entity,team=bw.pink,nbt={data:{bw:{wt:0b}}}] at @s if entity @a[tag=bw.play,gamemode=adventure,team=!bw.pink,distance=..40,sort=nearest,limit=1] run data modify entity @s ticks_since_last_hurt_by_mob set value 0

execute as @e[type=wither,tag=bw.entity,team=bw.green,nbt={data:{bw:{wt:0b}}}] at @s if entity @a[tag=bw.play,gamemode=adventure,team=!bw.green,distance=..40,sort=nearest,limit=1] run data modify entity @s last_hurt_by_mob set from entity @a[tag=bw.play,gamemode=adventure,team=!bw.green,distance=..40,sort=nearest,limit=1] UUID
execute as @e[type=wither,tag=bw.entity,team=bw.green,nbt={data:{bw:{wt:0b}}}] at @s if entity @a[tag=bw.play,gamemode=adventure,team=!bw.green,distance=..40,sort=nearest,limit=1] run data modify entity @s ticks_since_last_hurt_by_mob set value 0
