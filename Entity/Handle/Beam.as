#include "../Handle"

namespace Handle
{
    mixin class ASMBeam
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CBeam@ m_Beam;

        /**
         * @brief Resolve the wrapped entity as a beam.
         * @return The beam interface, or null when unavailable.
         */
        CBeam@ get_toBeam() property
        {
            if( this.Valid && this.m_Beam is null )
            {
                @this.m_Beam = cast<CBeam@>( this.m_EHandle.GetEntity() );
            }
            return this.m_Beam;
        }

        CBeam@ opImplConv()
        {
            return this.toBeam;
        }
    }

    class Beam : Handle, ASMBeam
    {
        Beam()
        {
        }

        Beam( CBeam@ handle )
        {
            this.SetEntity( handle );
        }

        Beam( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Handle::Clear();
            @this.m_Beam = null;
        }
    }
}
