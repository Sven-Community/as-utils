#include "Monster"

namespace Handle
{
    mixin class ASMCineMonster
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CCineMonster@ m_CBaseCineMonster;

        /**
         * @brief Resolve the wrapped entity as a cinematic monster.
         * @return The cinematic monster interface, or null when unavailable.
         */
        CCineMonster@ get_toCineMonster() property
        {
            if( this.Valid && this.m_CBaseCineMonster is null )
            {
                @this.m_CBaseCineMonster = cast<CCineMonster@>( this.m_EHandle.GetEntity() );
            }
            return this.m_CBaseCineMonster;
        }

        CCineMonster@ opImplConv()
        {
            return this.toCineMonster;
        }
    }

    class CineMonster : Monster, ASMCineMonster
    {
        CineMonster()
        {
        }

        CineMonster( CCineMonster@ handle )
        {
            this.SetEntity( handle );
        }

        CineMonster( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Monster::Clear();
            @this.m_CBaseCineMonster = null;
        }
    }
}
