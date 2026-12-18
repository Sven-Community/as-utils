#include "../Handle"

namespace Handle
{
    mixin class ASMDelay
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CBaseDelay@ m_CBaseDelay;

        /**
         * @brief Resolve the wrapped entity as a delayed entity.
         * @return The delayed entity interface, or null when unavailable.
         */
        CBaseDelay@ get_toDelay() property
        {
            if( this.Valid && this.m_CBaseDelay is null )
            {
                @this.m_CBaseDelay = cast<CBaseDelay@>( this.m_EHandle.GetEntity() );
            }
            return this.m_CBaseDelay;
        }

        CBaseDelay@ opImplConv()
        {
            return this.toDelay;
        }
    }

    class Delay : Handle, ASMDelay
    {
        Delay()
        {
        }

        Delay( CBaseDelay@ handle )
        {
            this.SetEntity( handle );
        }

        Delay( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Handle::Clear();
            @this.m_CBaseDelay = null;
        }
    }
}
