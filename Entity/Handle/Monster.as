#include "Toggle"

namespace Handle
{
    mixin class ASMMonster
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CBaseMonster@ m_CBaseMonster;

        /**
         * @brief Resolve the wrapped entity as a monster.
         * @return The monster interface, or null when the entity is not a monster.
         */
        CBaseMonster@ get_toMonster() property
        {
            if( this.Valid && this.m_CBaseMonster is null )
            {
                @this.m_CBaseMonster = cast<CBaseMonster@>( this.m_EHandle.GetEntity() );
            }
            return this.m_CBaseMonster;
        }

        CBaseMonster@ opImplConv()
        {
            return this.toMonster;
        }
    }

    class Monster : Toggle, ASMMonster
    {
        Monster()
        {
        }

        Monster( CBaseMonster@ handle )
        {
            this.SetEntity( handle );
        }

        Monster( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Toggle::Clear();
            @this.m_CBaseMonster = null;
        }
    }
}
