function ADVR.onLoad()
    pickup.name = "Frosted heart"
    pickup.desc = "Gain a heart container at the end of this current floor"
    pickup.weight = 80
    pickup.maxAmount = 1
    pickup.tier = 3
    pickup.amountUses = -1
    pickup.price = 20
    pickup.spawnsIn = { relicPool.SECRET, relicPool.SHOP, relicPool.CHEST, relicPool.GOLDEN_CHEST,
        relicPool.PODEST }
    pickup.supportedInMultiplayer = true
end

function ADVR.onPickup()
    pickup.RegisterItem()
    HasRecieved = false
end

function ADVR.onAfterBossAreaGenerated()
    if not HasRecieved then
        HasRecieved = true
        player.MaxHealth = player.MaxHealth + 2
        player.Health = player.Health + 2
        helperMethods.ShowMaxHealthPopup(1)
    end
end
