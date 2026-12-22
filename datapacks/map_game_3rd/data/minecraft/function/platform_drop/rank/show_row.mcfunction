##
## 掉落：输出一名玩家的排名行（执行者为玩家）
##
tellraw @a[team=platform_drop] ["§6§l第 ",{"score":{"name":"@s","objective":"platform_drop.rank"},"color":"yellow"}," 名 ",{"selector":"@s","color":"aqua"}," §7| §e得分 ",{"score":{"name":"@s","objective":"platform_drop.score"},"color":"yellow"}]
