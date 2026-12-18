#include "Monster"

namespace Handle
{
    mixin class ASMGrenade
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CGrenade@ m_Grenade;

        /**
         * @brief Resolve the wrapped entity as a grenade.
         * @return The grenade interface, or null when unavailable.
         */
        CGrenade@ get_toGrenade() property
        {
            if( this.Valid && this.m_Grenade is null )
            {
                @this.m_Grenade = cast<CGrenade@>( this.m_EHandle.GetEntity() );
            }
            return this.m_Grenade;
        }

        CGrenade@ opImplConv()
        {
            return this.toGrenade;
        }
    }

    class Grenade : Monster, ASMGrenade
    {
        Grenade()
        {
        }

        Grenade( CGrenade@ handle )
        {
            this.SetEntity( handle );
        }

        Grenade( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Monster::Clear();
            @this.m_Grenade = null;
        }
    }
}
