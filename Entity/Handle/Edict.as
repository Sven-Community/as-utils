namespace Handle
{
    mixin class ASMEdict
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected edict_t@ m_edict;

        /**
         * @brief Get the wrapped entity's edict.
         * @return The entity edict, or null when the handle is invalid.
         */
        edict_t@ get_toEdict() property
        {
            if( this.Valid && this.m_edict is null )
            {
                @this.m_edict = this.toEntity.edict();
            }
            return this.m_edict;
        }

        edict_t@ opImplConv()
        {
            return this.toEdict;
        }
    }

    class Edict : Handle, ASMEdict
    {
        Edict()
        {
        }

        Edict( edict_t@ handle )
        {
            this.SetEntity( g_EntityFuncs.Instance( handle ) );
        }

        Edict( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Handle::Clear();
            @this.m_edict = null;
        }
    }
}
