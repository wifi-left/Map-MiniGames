##
## 采蜜大作战：输出一名玩家的排名行（执行者为玩家）
##
tellraw @a[team=finder] ["§6§l第 ",{"score":{"name":"@s","objective":"finder.rank"},"color":"yellow"}," 名 ",{"selector":"@s","color":"aqua"}," §7| §e得分 ",{"score":{"name":"@s","objective":"finder.score"},"color":"yellow"}]
