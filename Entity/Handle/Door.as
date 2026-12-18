#include "Toggle"

namespace Handle
{
    mixin class ASMDoor
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CBaseDoor@ m_CBaseDoor;

        /**
         * @brief Resolve the wrapped entity as a door.
         * @return The door interface, or null when unavailable.
         */
        CBaseDoor@ get_toDoor() property
        {
            if( this.Valid && this.m_CBaseDoor is null )
            {
                @this.m_CBaseDoor = cast<CBaseDoor@>( this.m_EHandle.GetEntity() );
            }
            return this.m_CBaseDoor;
        }

        CBaseDoor@ opImplConv()
        {
            return this.toDoor;
        }
    }

    class Door : Toggle, ASMDoor
    {
        Door()
        {
        }

        Door( CBaseDoor@ handle )
        {
            this.SetEntity( handle );
        }

        Door( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Toggle::Clear();
            @this.m_CBaseDoor = null;
        }
    }
}
