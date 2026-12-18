#include "Delay"

namespace Handle
{
    mixin class ASMAnimating
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CBaseAnimating@ m_CBaseAnimating;

        /**
         * @brief Resolve the wrapped entity as an animating entity.
         * @return The animating entity interface, or null when unavailable.
         */
        CBaseAnimating@ get_toAnimating() property
        {
            if( this.Valid && this.m_CBaseAnimating is null )
            {
                @this.m_CBaseAnimating = cast<CBaseAnimating@>( this.m_EHandle.GetEntity() );
            }
            return this.m_CBaseAnimating;
        }

        CBaseAnimating@ opImplConv()
        {
            return this.toAnimating;
        }
    }

    class Animating : Delay, ASMAnimating
    {
        Animating()
        {
        }

        Animating( CBaseAnimating@ handle )
        {
            this.SetEntity( handle );
        }

        Animating( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Delay::Clear();
            @this.m_CBaseAnimating = null;
        }
    }
}
