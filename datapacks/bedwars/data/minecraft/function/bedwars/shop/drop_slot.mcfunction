# 商店防误放：把指定槽位里的物品作为掉落物放回商店处
# 参数 slot：商店容器槽位编号（0 - 26）
# 复制出物品数据（Slot 不是物品自身字段，需要去掉）后清空槽位，随后 resetshop 会重新补货
# 掉落物带 bw.shopdrop 标记：tick 里按 bw:1 清理掉落物的规则会跳过它，
# 这样职业临时工具（custom_data 里带 bw:1）被误放时也不会刚掉出来就被清掉
$data modify storage bedwars:shop tmp.item set from block ~ ~-1 ~ Items[{Slot:$(slot)b}]
data remove storage bedwars:shop tmp.item.Slot
summon item ~ ~ ~ {Tags:["bw.shopdrop.tmp"],PickupDelay:10s,Item:{id:"minecraft:stone"}}
data modify entity @e[tag=bw.shopdrop.tmp,sort=nearest,limit=1] Item set from storage bedwars:shop tmp.item
tag @e[tag=bw.shopdrop.tmp] add bw.shopdrop
tag @e[tag=bw.shopdrop.tmp] remove bw.shopdrop.tmp
$item replace block ~ ~-1 ~ container.$(slot) with air
