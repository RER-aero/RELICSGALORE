function ADVR.onLoad()
    pickup.name = "Scholars Mark"
    pickup.desc = "Once used, enemies will give insight on death for a short amount of time"
    pickup.weight = 85
    pickup.maxAmount = 1
    pickup.amountUses = 7
    pickup.price = 20
    pickup.tier = 2
    pickup.spawnsIn = { relicPool.PODEST, relicPool.SPECIAL, relicPool.SACRIFICE }
    pickup.isActivateItem = true
    pickup.supportedInMultiplayer = true
    IsActive = false
end

function ADVR.onPickup()
    pickup.RegisterUsable()
end

function ADVR.onPickupActivate()
    IsActive = true
    pickup.CallFunctionIn("Stop", 15)
end

function Stop()
    IsActive = false
end

function ADVR.onEntityDeath(living, source)
    if not IsActive then
        return
    end
    if living.IsEnemy() == false or source ~= player.LocalPlayerRef then
        return
    end
   player.Insight = player.Insight + 2
end
