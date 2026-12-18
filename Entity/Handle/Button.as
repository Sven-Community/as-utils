#include "Toggle"

namespace Handle
{
    mixin class ASMButton
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CBaseButton@ m_CBaseButton;

        /**
         * @brief Resolve the wrapped entity as a button.
         * @return The button interface, or null when unavailable.
         */
        CBaseButton@ get_toButton() property
        {
            if( this.Valid && this.m_CBaseButton is null )
            {
                @this.m_CBaseButton = cast<CBaseButton@>( this.m_EHandle.GetEntity() );
            }
            return this.m_CBaseButton;
        }

        CBaseButton@ opImplConv()
        {
            return this.toButton;
        }
    }

    class Button : Toggle, ASMButton
    {
        Button()
        {
        }

        Button( CBaseButton@ handle )
        {
            this.SetEntity( handle );
        }

        Button( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Toggle::Clear();
            @this.m_CBaseButton = null;
        }
    }
}
