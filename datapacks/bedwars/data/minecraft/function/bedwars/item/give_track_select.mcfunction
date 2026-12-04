# 「追溯指针」选择器：购买后拿到的道具（追踪前）
# 显示名为「追踪指南针 - 右键选择追踪对象」
# 右键（consumable）打开队伍选择 dialog；由进度 minecraft:bedwars/track_select 触发 item/track_use
# 选中队伍后由 item/track_pick 换成对应队伍的「追踪指南针」；选择无效队伍时不会消耗
give @s recovery_compass[max_stack_size=1,item_name=[{text:"追踪指南针",color:"aqua",italic:false},{text:" - 右键选择追踪对象",color:"gray",italic:false}],lore=["§7右键选择要追踪的队伍","§7选中后变成对应队伍的追踪指南针"],consumable={consume_seconds:0,animation:"none",has_consume_particles:false,on_consume_effects:[],sound:"minecraft:item.book.page_turn"},custom_data={bw_track_select:true}] 1
scoreboard players enable @s bw.track.pick
