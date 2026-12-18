#include "Animating"

namespace Handle
{
    mixin class ASMPlayerItem
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CBasePlayerItem@ m_CBasePlayerItem;

        /**
         * @brief Resolve the wrapped entity as a player item.
         * @return The player item interface, or null when unavailable.
         */
        CBasePlayerItem@ get_toPlayerItem() property
        {
            if( this.Valid && this.m_CBasePlayerItem is null )
            {
                @this.m_CBasePlayerItem = cast<CBasePlayerItem@>( this.m_EHandle.GetEntity() );
            }
            return this.m_CBasePlayerItem;
        }

        CBasePlayerItem@ opImplConv()
        {
            return this.toPlayerItem;
        }
    }

    class PlayerItem : Animating, ASMPlayerItem
    {
        PlayerItem()
        {
        }

        PlayerItem( CBasePlayerItem@ handle )
        {
            this.SetEntity( handle );
        }

        PlayerItem( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Animating::Clear();
            @this.m_CBasePlayerItem = null;
        }
    }
}
