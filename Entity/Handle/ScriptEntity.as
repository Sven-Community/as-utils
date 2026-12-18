namespace Handle
{
    mixin class ASMScriptEntity
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected ScriptClassInterface@ m_ScriptClass;

        /**
         * @brief Resolve the wrapped entity as a custom script entity.
         * @return The custom script interface, or null when unavailable.
         */
        ScriptClassInterface@ get_toCustomEntity() property
        {
            if( this.Valid && this.m_ScriptClass is null )
            {
                @this.m_ScriptClass = CastToScriptClass( this.m_EHandle.GetEntity() );
            }
            return this.m_ScriptClass;
        }

        ScriptClassInterface@ opImplConv()
        {
            return this.get_toCustomEntity();
        }
    }

    class ScriptEntity : Handle, ASMScriptEntity
    {
        ScriptEntity()
        {
        }

        ScriptEntity( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Handle::Clear();
            @this.m_ScriptClass = null;
        }
    }
}
