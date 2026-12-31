##
## 节日游戏：春节·红包雨 拾取判定（执行者为掉落物 item 实体）
## 不主动清理：掉落物初始 Age=5400s，由原版 Age 到 6000 刻时自然消失（600 刻 = 30 秒）
##
# 附近没有可拾取玩家：保留
execute unless entity @a[tag=festival.play,gamemode=adventure,distance=..1.5] run return 0

# 判定种类（1 普通红包 / 2 金色福袋 / 3 炸弹）
scoreboard players set festival.drop.kind board 0
execute if data entity @s {Item:{components:{"minecraft:custom_data":{festival_kind:1}}}} run scoreboard players set festival.drop.kind board 1
execute if data entity @s {Item:{components:{"minecraft:custom_data":{festival_kind:2}}}} run scoreboard players set festival.drop.kind board 2
execute if data entity @s {Item:{components:{"minecraft:custom_data":{festival_kind:3}}}} run scoreboard players set festival.drop.kind board 3

# 最近的合格玩家拾取，然后销毁掉落物
execute as @a[tag=festival.play,gamemode=adventure,distance=..1.5,sort=nearest,limit=1] run function minecraft:festival/redpacket/pickup
kill @s
