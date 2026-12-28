## 对局内每秒逻辑（由 second 在 bw.state = 1.. 时调用）
## 等待 / 倒计时 / 重置中不执行，避免起床大厅每秒跑实体扫描和整店补货
##
## 追踪指南针（放在最前：后面其他行动栏可以覆盖它）
## 行动栏和指针都只在主手 / 副手生效（背包里的不显示、不更新）
execute as @a[tag=bw.play] at @s if items entity @s weapon.* compass[custom_data~{bw_track_item:1b}] run function minecraft:bedwars/item/track/update

execute as @e[tag=bw.tntsheep] at @s run function bedwars/item/sheepsecond

## 救援平台：每秒递减，15 秒后自动收回
execute as @e[tag=bw.pf] at @s run function minecraft:bedwars/item/platform_tick

## 蠹虫：45 秒后回收
execute as @e[tag=bw.bug] at @s run scoreboard players add @s board 1
execute as @e[tag=bw.bug,scores={board=45..}] run kill @s

## 铁傀儡守卫：每秒刷新索敌目标与寿命
execute as @e[tag=bw.golem] at @s run function minecraft:bedwars/item/golem_second

## 最终对决凋灵：每秒检查/刷新仇恨（目标失效时才改锁最近的敌对玩家）
execute as @e[type=wither,tag=bw.entity] at @s run function minecraft:bedwars/events/wither_second

## 魔法牛奶 / 无敌卷轴：按秒递减
execute as @a[scores={bw.milk.t=1..}] run scoreboard players remove @s bw.milk.t 1
execute as @a[tag=bw.milk,scores={bw.milk.t=..0}] run function minecraft:bedwars/item/milk_end
execute as @a[scores={bw.invul.t=1..}] run scoreboard players remove @s bw.invul.t 1
execute as @a[tag=bw.invul,scores={bw.invul.t=..0}] run function minecraft:bedwars/item/invul_end

## 僵尸潮（模式 6）
execute if score bw.mode state matches 6 run function minecraft:bedwars/special/zombie_wave
# 僵尸寿命 90 秒：比 2 分钟一波的间隔短，所以每波都会在下一波刷新前清干净
execute as @e[tag=bw.zombie] at @s run scoreboard players add @s board 1
execute as @e[tag=bw.zombie,scores={board=90..}] run kill @s

## 永久床（模式 7）：行动栏显示剩余重生次数
execute if score bw.mode state matches 7 run function minecraft:bedwars/special/lives_bar

function minecraft:bedwars/buffs
## Death
scoreboard players remove @a[tag=bw.fhing] player.board 1
execute as @a[tag=bw.fhing] if score @s player.board matches ..0 run function minecraft:bedwars/during/player/teleport
tellraw @a[tag=bw.fhing] ["§e你将在",{"score":{"objective":"player.board","name":"*"},"color":"red"},"§e秒后重生！"]
title @a[tag=bw.fhing] title ["§c你死了！"]
title @a[tag=bw.fhing] subtitle ["§e你将在",{"score":{"objective": "player.board","name": "*"},"color":"red"},"§e秒后重生！"]

## Other
recipe take @a[tag=bw.player] *

## Shop Item
function bedwars/shop/resetshop

## Events
execute if score bw.state state matches 1..5 run function bedwars/events/eventsecond

## 出生点 / 商店附近的放置保护（每秒一次）
function minecraft:bedwars/protect/tick

# 建造高度限制（上限 y116）：只清理“接近限高”的玩家/实体附近，不再每秒清整个扩大后的限高带
# 121~122 是新增的两层屏障，属于硬顶，不参与清理
# 玩家能放置的最高位置大约在脚下 +6 格，因此只处理 y>=110 的目标；半径 8 覆盖放置距离
execute as @a[tag=bw.play,y=110,dy=45] at @s run fill ~-8 117 ~-8 ~8 120 ~8 minecraft:air destroy
# 会自己放方块的实体：速建防御塔（向上搭 7 层）、救援平台（脚下 3×3）
execute as @e[tag=bw.tower.building,y=110,dy=45] at @s run fill ~-8 117 ~-8 ~8 120 ~8 minecraft:air destroy
execute as @e[tag=bw.pf,y=110,dy=45] at @s run fill ~-8 117 ~-8 ~8 120 ~8 minecraft:air destroy
# 兜底：搭桥蛋飞进限高区域时轨迹可能超出本地半径，整片限高带清一次（平时不触发）
execute if entity @e[type=egg,y=110,dy=45] run fill -492 117 1899 -116 120 1521 minecraft:air destroy
