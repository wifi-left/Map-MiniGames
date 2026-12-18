##
## 盲盒拍卖会：调试——查看当前状态
##
tellraw @s ["§6[拍卖会调试] state=",{"score":{"name":"auction.state","objective":"state"}}," §7round=",{"score":{"name":"auction.round","objective":"board"}},"/",{"score":{"name":"auction.rounds","objective":"board"}}," §7price=",{"score":{"name":"auction.price","objective":"board"}}," §7time=",{"score":{"name":"auction.time","objective":"board"}}," §7active=",{"score":{"name":"auction.active","objective":"board"}}," §7pcount=",{"score":{"name":"auction.pcount","objective":"board"}}]
execute if data storage auction:round cat run tellraw @s ["§7当前盲盒：类别 ",{"nbt":"cat_name","storage":"auction:round"}," §7标签 ",{"nbt":"label_name","storage":"auction:round"}," §7实际 ",{"nbt":"actual_name","storage":"auction:round"}," §7物品 ",{"nbt":"item_name","storage":"auction:round"},"（价值 ",{"nbt":"item_value","storage":"auction:round"}," 金币） 错误包装=",{"nbt":"miswrap","storage":"auction:round"}]
