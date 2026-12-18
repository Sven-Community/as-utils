namespace Handle
{
    mixin class ASMEntvars
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected entvars_t@ m_entvars;

        /**
         * @brief Get the wrapped entity's edict.
         * @return The entity edict, or null when the handle is invalid.
         */
        entvars_t@ get_toEntvars() property
        {
            if( this.Valid && this.m_entvars is null )
            {
                @this.m_entvars = this.toEntity.pev;
            }
            return this.m_entvars;
        }

        entvars_t@ opImplConv()
        {
            return this.toEntvars;
        }
    }

    class Entvars : Handle, ASMEntvars
    {
        Entvars()
        {
        }

        Entvars( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Handle::Clear();
            @this.m_entvars = null;
        }
    }
}
