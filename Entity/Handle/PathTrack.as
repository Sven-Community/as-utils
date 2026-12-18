#include "../Handle"

namespace Handle
{
    mixin class ASMPathTrack
    {
        // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
        protected CPathTrack@ m_PathTrack;

        /**
         * @brief Resolve the wrapped entity as a path track.
         * @return The path track interface, or null when unavailable.
         */
        CPathTrack@ get_toPathTrack() property
        {
            if( this.Valid && this.m_PathTrack is null )
            {
                @this.m_PathTrack = cast<CPathTrack@>( this.m_EHandle.GetEntity() );
            }
            return this.m_PathTrack;
        }

        CPathTrack@ opImplConv()
        {
            return this.toPathTrack;
        }
    }

    class PathTrack : Handle, ASMPathTrack
    {
        PathTrack()
        {
        }

        PathTrack( CPathTrack@ handle )
        {
            this.SetEntity( handle );
        }

        PathTrack( CBaseEntity@ handle )
        {
            this.SetEntity( handle );
        }

        /**
         * @brief Clean up all handles for reuse.
         */
        void Clear()
        {
            Handle::Clear();
            @this.m_PathTrack = null;
        }
    }
}
