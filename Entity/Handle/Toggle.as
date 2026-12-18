#include "Animating"

namespace Handle
{
    mixin class ASMToggle
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CBaseToggle@ m_CBaseToggle;

        /**
         * @brief Resolve the wrapped entity as a toggle entity.
         * @return The toggle entity interface, or null when unavailable.
         */
        CBaseToggle@ get_toToggle() property
        {
            if( this.Valid && this.m_CBaseToggle is null )
            {
                @this.m_CBaseToggle = cast<CBaseToggle@>( this.m_EHandle.GetEntity() );
            }
            return this.m_CBaseToggle;
        }

        CBaseToggle@ opImplConv()
        {
            return this.toToggle;
        }
    }

    class Toggle : Animating, ASMToggle
    {
        Toggle()
        {
        }

        Toggle( CBaseToggle@ handle )
        {
            this.SetEntity( handle );
        }

        Toggle( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Animating::Clear();
            @this.m_CBaseToggle = null;
        }
    }
}
