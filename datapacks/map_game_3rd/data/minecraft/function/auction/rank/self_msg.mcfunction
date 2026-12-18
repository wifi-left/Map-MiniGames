##
## 盲盒拍卖会：向每位参与者输出自己的名次/金币/拍得件数（执行者为玩家）
##
tellraw @s ["§6你的名次：§e第 ",{"score":{"name":"@s","objective":"auction.rank"}}," §6名 | 金币：§6",{"score":{"name":"@s","objective":"auction.gold"}}," §7（拍得 ",{"score":{"name":"@s","objective":"auction.wins"}}," §7件）"]
