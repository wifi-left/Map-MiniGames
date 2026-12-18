##
## 盲盒拍卖会：非边界档相邻偏移高低各半
##
execute store result score auction.coin board run random value 0..1
execute if score auction.label board matches 1 if score auction.coin board matches 0 run scoreboard players set auction.actual board 0
execute if score auction.label board matches 1 if score auction.coin board matches 1 run scoreboard players set auction.actual board 2
execute if score auction.label board matches 2 if score auction.coin board matches 0 run scoreboard players set auction.actual board 1
execute if score auction.label board matches 2 if score auction.coin board matches 1 run scoreboard players set auction.actual board 3
execute if score auction.label board matches 3 if score auction.coin board matches 0 run scoreboard players set auction.actual board 2
execute if score auction.label board matches 3 if score auction.coin board matches 1 run scoreboard players set auction.actual board 4
