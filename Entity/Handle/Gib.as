#include "../Handle"

namespace Handle
{
    mixin class ASMGib
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CGib@ m_Gib;

        /**
         * @brief Resolve the wrapped entity as a gib.
         * @return The gib interface, or null when unavailable.
         */
        CGib@ get_toGib() property
        {
            if( this.Valid && this.m_Gib is null )
            {
                @this.m_Gib = cast<CGib@>( this.m_EHandle.GetEntity() );
            }
            return this.m_Gib;
        }

        CGib@ opImplConv()
        {
            return this.toGib;
        }
    }

    class Gib : Handle, ASMGib
    {
        Gib()
        {
        }

        Gib( CGib@ handle )
        {
            this.SetEntity( handle );
        }

        Gib( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Handle::Clear();
            @this.m_Gib = null;
        }
    }
}
