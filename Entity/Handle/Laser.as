#include "Beam"

namespace Handle
{
    mixin class ASMLaser
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CLaser@ m_Laser;

        /**
         * @brief Resolve the wrapped entity as a laser.
         * @return The laser interface, or null when unavailable.
         */
        CLaser@ get_toLaser() property
        {
            if( this.Valid && this.m_Laser is null )
            {
                @this.m_Laser = cast<CLaser@>( this.m_EHandle.GetEntity() );
            }
            return this.m_Laser;
        }

        CLaser@ opImplConv()
        {
            return this.toLaser;
        }
    }

    class Laser : Beam, ASMLaser
    {
        Laser()
        {
        }

        Laser( CLaser@ handle )
        {
            this.SetEntity( handle );
        }

        Laser( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Beam::Clear();
            @this.m_Laser = null;
        }
    }
}
