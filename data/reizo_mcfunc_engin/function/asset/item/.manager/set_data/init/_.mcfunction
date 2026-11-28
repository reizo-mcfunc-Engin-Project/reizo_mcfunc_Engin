#> reizo_mcfunc_engin:asset/item/.manager/set_data/init/_
#
# 
#
# @within function reizo_mcfunc_engin:asset/item/.manager/init/_

# 名前
data modify entity @s Item.components."minecraft:item_name" set from storage reizo_mcfunc_engin:item Register.Name

# 説明文
data modify entity @s Item.components."minecraft:lore" set from storage reizo_mcfunc_engin:item Register.Lore

# 消費
data modify entity @s Item.components."minecraft:consumable" set from storage reizo_mcfunc_engin:item Register.Consumable

# ThisとFieldをCustomDataに入れる。
data modify entity @s Item.components."minecraft:custom_data".Item.Field set from storage reizo_mcfunc_engin:item Field

#> 実行されるスロット
    # チェック
    execute if data storage reizo_mcfunc_engin:item Register.Slot run function reizo_mcfunc_engin:asset/item/.manager/set_data/init/slot/_
    # 実行できるスロットの量を保存
    execute store result entity @s Item.components."minecraft:custom_data".Item.Registry.SlotLen int 1 run data get storage reizo_mcfunc_engin:item Registry.Slot.data

# NotHoldが有効ならInventoryもターゲットにされる。
execute \
if data storage reizo_mcfunc_engin:item Register{NotHold:1b} run \
data modify storage reizo_mcfunc_engin:item Registry.TargetType set value "Inventory"

# トリガー
execute if data storage reizo_mcfunc_engin:item Register.Trigger run function reizo_mcfunc_engin:asset/item/.manager/set_data/init/trigger/_

# Registryに格納するもの
    # Extends
    data modify entity @s Item.components."minecraft:custom_data".Item.Registry.Extends set from storage reizo_mcfunc_engin:item Register.Extends
    # NotHold
    execute unless data storage reizo_mcfunc_engin:item Register.NotHold run data modify entity @s Item.components."minecraft:custom_data".Item.Registry.NotHold set value 0b
    data modify entity @s Item.components."minecraft:custom_data".Item.Registry.NotHold set from storage reizo_mcfunc_engin:item Register.NotHold
    # IsTicking
    execute unless data storage reizo_mcfunc_engin:item Register.IsTicking run data modify entity @s Item.components."minecraft:custom_data".Item.Registry.IsTicking set value 1b
    data modify entity @s Item.components."minecraft:custom_data".Item.Registry.IsTicking set from storage reizo_mcfunc_engin:item Register.IsTicking
    # Drop
    data modify entity @s Item.components."minecraft:custom_data".Item.Registry.Drop set from storage reizo_mcfunc_engin:item Register.Drop
    # Slot
    data modify entity @s Item.components."minecraft:custom_data".Item.Registry.Slot set from storage reizo_mcfunc_engin:item Registry.Slot.data
    # TargetType
    data modify entity @s Item.components."minecraft:custom_data".Item.Registry.TargetType set from storage reizo_mcfunc_engin:item Registry.TargetType

#> ROM系
    # Cache
    execute if data storage reizo_mcfunc_engin:item Register.Extends run function reizo_mcfunc_engin:asset/item/.manager/set_data/init/cache/_
    # Romに焼きこむ
    data modify storage reizo_mcfunc_engin:context Rom merge from storage reizo_mcfunc_engin:item Rom
    # Pull
    function reizo_mcfunc_engin:asset/item/.manager/context/rom/pull