#include "../Handle"

namespace Handle
{
    mixin class ASMTank
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CBaseTank@ m_CBaseTank;

        /**
         * @brief Resolve the wrapped entity as a tank.
         * @return The tank interface, or null when unavailable.
         */
        CBaseTank@ get_toTank() property
        {
            if( this.Valid && this.m_CBaseTank is null )
            {
                @this.m_CBaseTank = cast<CBaseTank@>( this.m_EHandle.GetEntity() );
            }
            return this.m_CBaseTank;
        }

        CBaseTank@ opImplConv()
        {
            return this.toTank;
        }
    }

    class Tank : Handle, ASMTank
    {
        Tank()
        {
        }

        Tank( CBaseTank@ handle )
        {
            this.SetEntity( handle );
        }

        Tank( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Handle::Clear();
            @this.m_CBaseTank = null;
        }
    }
}
