#include "../Handle"

namespace Handle
{
    mixin class ASMSprite
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CSprite@ m_Sprite;

        /**
         * @brief Resolve the wrapped entity as a sprite.
         * @return The sprite interface, or null when unavailable.
         */
        CSprite@ get_toSprite() property
        {
            if( this.Valid && this.m_Sprite is null )
            {
                @this.m_Sprite = cast<CSprite@>( this.m_EHandle.GetEntity() );
            }
            return this.m_Sprite;
        }

        CSprite@ opImplConv()
        {
            return this.toSprite;
        }
    }

    class Sprite : Handle, ASMSprite
    {
        Sprite()
        {
        }

        Sprite( CSprite@ handle )
        {
            this.SetEntity( handle );
        }

        Sprite( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Handle::Clear();
            @this.m_Sprite = null;
        }
    }
}
