#include "../Handle"

namespace Handle
{
    mixin class ASMItemInventory
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CItemInventory@ m_ItemInventory;

        /**
         * @brief Resolve the wrapped entity as an inventory item.
         * @return The inventory interface, or null when unavailable.
         */
        CItemInventory@ get_toItemInventory() property
        {
            if( this.Valid && this.m_ItemInventory is null )
            {
                @this.m_ItemInventory = cast<CItemInventory@>( this.m_EHandle.GetEntity() );
            }
            return this.m_ItemInventory;
        }

        CItemInventory@ opImplConv()
        {
            return this.toItemInventory;
        }
    }

    class ItemInventory : Handle, ASMItemInventory
    {
        ItemInventory()
        {
        }

        ItemInventory( CItemInventory@ handle )
        {
            this.SetEntity( handle );
        }

        ItemInventory( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Handle::Clear();
            @this.m_ItemInventory = null;
        }
    }
}
