#> reizo_mcfunc_engin:asset/item/.manager/set_data/init/slot/mainhand
#
# メインハンドは一見equipmentに見えるが「インベントリから実行する」ものなので対象がインベントリになる。
#
# @within function reizo_mcfunc_engin:asset/item/.manager/set_data/init/slot/_

# データ追加
data modify storage reizo_mcfunc_engin:item Registry.Slot.data append value {Value:-1}

# TargetTypeを確定させる。
data modify storage reizo_mcfunc_engin:item Registry.TargetType set value "Inventory"

# 再帰汎用処理
function reizo_mcfunc_engin:asset/item/.manager/set_data/init/slot/rec