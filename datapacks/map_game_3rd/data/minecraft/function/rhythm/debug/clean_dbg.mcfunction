##
## 节奏回响：调试——清理强制序列/长度校验使用的临时 storage 键
## 所有校验失败分支与成功结束均调用，避免残留旧参数被下一次误用
##
data remove storage rhythm:temp dbg_force
data remove storage rhythm:temp dbg_seq_idx
data remove storage rhythm:temp dbg_elem
data remove storage rhythm:temp dbg_norm
