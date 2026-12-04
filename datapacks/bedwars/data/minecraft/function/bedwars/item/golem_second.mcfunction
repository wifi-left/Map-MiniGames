# 铁傀儡守卫：每秒刷新索敌目标与寿命（执行者 = 傀儡，位置已在傀儡上）
# 原生目标选择器用的就是 persistentAngerTarget，所以只要把最近敌人的 UUID 写进 angry_at 就会被追打
# anger_end_time 已在放下时设成极大的 long，这里只负责换目标
execute if entity @s[team=bw.blue] run data modify entity @s angry_at set from entity @a[tag=bw.play,gamemode=adventure,team=!bw.blue,distance=..24,sort=nearest,limit=1] UUID
execute if entity @s[team=bw.red] run data modify entity @s angry_at set from entity @a[tag=bw.play,gamemode=adventure,team=!bw.red,distance=..24,sort=nearest,limit=1] UUID
execute if entity @s[team=bw.yellow] run data modify entity @s angry_at set from entity @a[tag=bw.play,gamemode=adventure,team=!bw.yellow,distance=..24,sort=nearest,limit=1] UUID
execute if entity @s[team=bw.orange] run data modify entity @s angry_at set from entity @a[tag=bw.play,gamemode=adventure,team=!bw.orange,distance=..24,sort=nearest,limit=1] UUID
execute if entity @s[team=bw.black] run data modify entity @s angry_at set from entity @a[tag=bw.play,gamemode=adventure,team=!bw.black,distance=..24,sort=nearest,limit=1] UUID
execute if entity @s[team=bw.white] run data modify entity @s angry_at set from entity @a[tag=bw.play,gamemode=adventure,team=!bw.white,distance=..24,sort=nearest,limit=1] UUID
execute if entity @s[team=bw.pink] run data modify entity @s angry_at set from entity @a[tag=bw.play,gamemode=adventure,team=!bw.pink,distance=..24,sort=nearest,limit=1] UUID
execute if entity @s[team=bw.green] run data modify entity @s angry_at set from entity @a[tag=bw.play,gamemode=adventure,team=!bw.green,distance=..24,sort=nearest,limit=1] UUID

# 头顶名称：每秒刷新剩余血量与剩余寿命
# 血量取当前 Health，上限取 max_health 基础值；寿命取隐藏 night_vision 效果的剩余 tick 数 × 0.05
execute if data entity @s active_effects[{id:"minecraft:night_vision"}] store result entity @s data.bw.golem.hp int 1 run data get entity @s Health 1
execute if data entity @s active_effects[{id:"minecraft:night_vision"}] store result entity @s data.bw.golem.hp_max int 1 run attribute @s minecraft:max_health base get
execute if data entity @s active_effects[{id:"minecraft:night_vision"}] store result entity @s data.bw.golem.s int 0.05 run data get entity @s active_effects[{id:"minecraft:night_vision"}].duration
execute if data entity @s active_effects[{id:"minecraft:night_vision"}] run function bedwars/item/golem_name with entity @s data.bw.golem

# 寿命 120 秒：golem_place 挂的隐藏 night_vision 效果到期就回收
execute unless data entity @s active_effects[{id:"minecraft:night_vision"}] run kill @s
