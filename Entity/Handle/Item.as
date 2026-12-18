#include "../Handle"

namespace Handle
{
    mixin class ASMItem
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CItem@ m_Item;

        /**
         * @brief Resolve the wrapped entity as an item.
         * @return The item interface, or null when unavailable.
         */
        CItem@ get_toItem() property
        {
            if( this.Valid && this.m_Item is null )
            {
                @this.m_Item = cast<CItem@>( this.m_EHandle.GetEntity() );
            }
            return this.m_Item;
        }

        CItem@ opImplConv()
        {
            return this.toItem;
        }
    }

    class Item : Handle, ASMItem
    {
        Item()
        {
        }

        Item( CItem@ handle )
        {
            this.SetEntity( handle );
        }

        Item( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Handle::Clear();
            @this.m_Item = null;
        }
    }
}
