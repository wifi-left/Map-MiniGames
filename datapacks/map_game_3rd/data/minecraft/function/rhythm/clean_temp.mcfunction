##
## 节奏回响：清理本模块在 storage rhythm:temp 下的全部临时键（不影响 rhythm:config / rhythm:state）
##
schedule clear minecraft:rhythm/debug/preview_step
data remove storage rhythm:temp entry
data remove storage rhythm:temp snapshot
data remove storage rhythm:temp idx
data remove storage rhythm:temp seq_item
data remove storage rhythm:temp seq_read
data remove storage rhythm:temp note_req
data remove storage rhythm:temp note_idx
data remove storage rhythm:temp note_cur
data remove storage rhythm:temp note_idx_self
data remove storage rhythm:temp note_cur_self
data remove storage rhythm:temp melody_pick
data remove storage rhythm:temp melody_sel
data remove storage rhythm:temp melody_notes
data remove storage rhythm:temp melody_pos
data remove storage rhythm:temp preview_name
data remove storage rhythm:temp preview_pos
data remove storage rhythm:temp preview_note
data remove storage rhythm:temp preview_note_idx
data remove storage rhythm:temp preview_note_cfg
data remove storage rhythm:temp capture
data remove storage rhythm:temp rank_i
data remove storage rhythm:temp order
data remove storage rhythm:temp order_get
data remove storage rhythm:temp row_idx
data remove storage rhythm:temp row
data remove storage rhythm:temp self_idx
data remove storage rhythm:temp timefmt
data remove storage rhythm:temp dbg_force
data remove storage rhythm:temp dbg_seq_idx
data remove storage rhythm:temp dbg_elem
data remove storage rhythm:temp dbg_norm
