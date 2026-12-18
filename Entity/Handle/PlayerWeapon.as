#include "PlayerItem"

namespace Handle
{
    mixin class ASMPlayerWeapon
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CBasePlayerWeapon@ m_CBasePlayerWeapon;

        /**
         * @brief Resolve the wrapped entity as a player weapon.
         * @return The player weapon interface, or null when unavailable.
         */
        CBasePlayerWeapon@ get_toPlayerWeapon() property
        {
            if( this.Valid && this.m_CBasePlayerWeapon is null )
            {
                @this.m_CBasePlayerWeapon = cast<CBasePlayerWeapon@>( this.m_EHandle.GetEntity() );
            }
            return this.m_CBasePlayerWeapon;
        }

        CBasePlayerWeapon@ opImplConv()
        {
            return this.toPlayerWeapon;
        }
    }

    class PlayerWeapon : PlayerItem, ASMPlayerWeapon
    {
        PlayerWeapon()
        {
        }

        PlayerWeapon( CBasePlayerWeapon@ handle )
        {
            this.SetEntity( handle );
        }

        PlayerWeapon( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            PlayerItem::Clear();
            @this.m_CBasePlayerWeapon = null;
        }
    }
}
