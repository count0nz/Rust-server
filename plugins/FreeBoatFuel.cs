using Oxide.Core.Plugins;

namespace Oxide.Plugins
{
    [Info("Free Boat Fuel", "Phillip", "1.0.0")]
    [Description("Boats do not consume fuel.")]
    public class FreeBoatFuel : RustPlugin
    {
        // Returning false stops the fuel item being consumed.
        private object OnFuelConsume(EntityFuelSystem fuelSystem, Item fuel, BaseEntity entity)
        {
            if (entity is BaseBoat)
                return false;

            return null;
        }
    }
}
