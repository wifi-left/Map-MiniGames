##
## 盲盒拍卖会：清除本游戏队伍所有成员的举牌物品
##
clear @a[team=auction] *[custom_data~{auction_bid:5}]
clear @a[team=auction] *[custom_data~{auction_bid:10}]
clear @a[team=auction] *[custom_data~{auction_bid:25}]
clear @a[team=auction] *[custom_data~{auction_bid:50}]
clear @a[team=auction] *[custom_data~{auction_bid:0}]
