#include "Monster"

namespace Handle
{
    mixin class ASMPlayer
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CBasePlayer@ m_CBasePlayer;

        /**
         * @brief Resolve the wrapped entity as a player.
         * @return The player interface, or null when the entity is not a player.
         */
        CBasePlayer@ get_toPlayer() property
        {
            if( this.Valid && this.m_CBasePlayer is null )
            {
                @this.m_CBasePlayer = cast<CBasePlayer@>( this.m_EHandle.GetEntity() );
            }
            return this.m_CBasePlayer;
        }

        CBasePlayer@ opImplConv()
        {
            return this.toPlayer;
        }
    }

    class Player : Monster, ASMPlayer
    {
        Player()
        {
        }

        Player( CBasePlayer@ handle )
        {
            this.SetEntity( handle );
        }

        Player( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Monster::Clear();
            @this.m_CBasePlayer = null;
        }
    }
}
