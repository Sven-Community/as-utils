#include "Animating"

namespace Handle
{
    mixin class ASMPlayerAmmo
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CBasePlayerAmmo@ m_CBasePlayerAmmo;

        /**
         * @brief Resolve the wrapped entity as player ammunition.
         * @return The player ammunition interface, or null when unavailable.
         */
        CBasePlayerAmmo@ get_toPlayerAmmo() property
        {
            if( this.Valid && this.m_CBasePlayerAmmo is null )
            {
                @this.m_CBasePlayerAmmo = cast<CBasePlayerAmmo@>( this.m_EHandle.GetEntity() );
            }
            return this.m_CBasePlayerAmmo;
        }

        CBasePlayerAmmo@ opImplConv()
        {
            return this.toPlayerAmmo;
        }
    }

    class PlayerAmmo : Animating, ASMPlayerAmmo
    {
        PlayerAmmo()
        {
        }

        PlayerAmmo( CBasePlayerAmmo@ handle )
        {
            this.SetEntity( handle );
        }

        PlayerAmmo( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Animating::Clear();
            @this.m_CBasePlayerAmmo = null;
        }
    }
}
