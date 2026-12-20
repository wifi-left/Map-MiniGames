##
## 工坊大师：按当前订单谓词检查并消耗执行者主手对应数量的目标物品（宏，参数来自 cur）
## 匹配成功时将 workshop.deliver.ok 置 1 并消耗 count 个；失败不消耗
##
$execute if items entity @s weapon.mainhand $(pred) run scoreboard players set workshop.deliver.ok board 1
$execute if score workshop.deliver.ok board matches 1 run clear @s $(pred) $(count)
