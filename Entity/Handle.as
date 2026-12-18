/**
*   MIT License
*
*   Copyright (c) 2026 Mikk155
*
*   Permission is hereby granted, free of charge, to any person obtaining a copy
*   of this software and associated documentation files (the "Software"), to deal
*   in the Software without restriction, including without limitation the rights
*   to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
*   copies of the Software, and to permit persons to whom the Software is
*   furnished to do so, subject to the following conditions:
*
*   The above copyright notice and this permission notice shall be included in all
*   copies or substantial portions of the Software.
*
*   THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
*   IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
*   FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
*   AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
*   LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
*   OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
*   SOFTWARE.
**/

/**
 * @brief Base handle shared by every entity wrapper.
 *
 * Stores an EHandle as the source of truth and lazily resolves the base entity
 * interface, so casting is only paid once per wrapper instance.
 */
class Handle
{
    protected EHandle m_EHandle;

    // DO NOT CALL USE IF @p m_EHandle IS NOT VALID!
    protected CBaseEntity@ m_CBaseEntity;

    /**
     * @brief Assign an entity handle to this wrapper.
     * @param handle Entity handle to store.
     * @return This wrapper.
     */
    Handle@ SetEntity( EHandle handle )
    {
        this.Clear();
        this.m_EHandle = handle;
        return this;
    }

    /**
     * @brief Assign an entity interface to this wrapper.
     * @param handle Entity interface used to create the internal handle.
     * @return This wrapper.
     */
    Handle@ SetEntity( CBaseEntity@ handle )
    {
        this.Clear();
        this.m_EHandle = EHandle( handle );
        @this.m_CBaseEntity = handle;
        return this;
    }

    /**
     * @brief Assign another wrapper's entity to this wrapper.
     * @param handle Wrapper containing the entity handle to copy.
     * @return This wrapper.
     */
    Handle@ SetEntity( Handle@ handle )
    {
        this.Clear();
        if( handle !is null )
        {
            this.m_EHandle = handle.toHandle;
        }
        return this;
    }

    Handle@ opHndlAssign( Handle@ handle )
    {
        if( handle !is null )
        {
            this.SetEntity( handle.toHandle );
        }
        return this;
    }

    Handle@ opHndlAssign( CBaseEntity@ handle )
    {
        this.SetEntity( handle );
        return this;
    }

    Handle@ opAssign( CBaseEntity@ handle )
    {
        this.SetEntity( handle );
        return this;
    }

    Handle@ opAssign( Handle&in handle )
    {
        this.SetEntity( handle.m_EHandle );
        return this;
    }

    Handle@ opAssign( EHandle&in handle )
    {
        this.SetEntity( handle );
        return this;
    }

    /**
     * @brief Construct a wrapper by copying another wrapper.
     * @param handle Wrapper whose handle is copied.
     */
    Handle( Handle&in handle )
    {
        this.m_EHandle = handle.m_EHandle;
    }

    /**
     * @brief Construct a wrapper from an entity interface.
     * @param handle Entity interface used to create the internal handle.
     */
    Handle( CBaseEntity@ handle )
    {
        this.m_EHandle = EHandle( handle );
    }

    /**
     * @brief Construct a wrapper from an edict interface.
     * @param handle Entity interface used to create the internal handle.
     */
    Handle( edict_t@ handle )
    {
        this.m_EHandle = EHandle( g_EntityFuncs.Instance( handle ) );
    }

    /**
     * @brief Construct a wrapper from an entity index.
     * @param handle Entity index used to create the internal handle.
     */
    Handle( int handle )
    {
        this.m_EHandle = EHandle( g_EntityFuncs.Instance( handle ) );
    }

    /**
     * @brief Construct a wrapper from an entity handle.
     * @param handle Entity handle to store.
     */
    Handle( EHandle handle )
    {
        this.m_EHandle = handle;
    }

    /**
     * @brief Construct an empty wrapper.
     */
    Handle() {}

    bool opEquals( Handle@&in other )
    {
        CBaseEntity@ otherEntity = null;

        if( other !is null )
        {
            @otherEntity = other.toEntity;
        }

        CBaseEntity@ thisEntity = this.toEntity;

        return ( otherEntity !is null && thisEntity !is null && otherEntity is thisEntity );
    }

    /**
     * @brief Remove the wrapped entity immediately or mark it for removal.
     * UpdateOnRemove is automatically called.
     * @param killNow Remove the entity immediately when true; otherwise mark it
     * for removal at the end of the frame.
     * @return This wrapper.
     */
    void Remove( bool killNow = false )
    {
        CBaseEntity@ entity = this.toEntity;

        if( entity !is null )
        {
            entity.UpdateOnRemove();

            if( killNow )
            {
                g_EntityFuncs.Remove( entity );
            }
            else
            {
                entity.pev.flags |= FL_KILLME;
            }
        }

        this.Clear();
    }

    /**
     * @brief Check whether the internal entity handle is still valid.
     * @return True when the wrapped entity still exists.
     */
    bool get_Valid() property
    {
        if( !this.m_EHandle.IsValid() || this.m_EHandle.GetEntity() is null )
        {
            // Clear all handles before accessing to them or the game will crash by invalid memory corruption.
            this.Clear();
            return false;
        }
        return true;
    }

    /**
     * @brief Clean up all handles for reuse.
     */
    void Clear()
    {
        this.m_EHandle = EHandle();
        @this.m_CBaseEntity = null;
    }

    /**
     * @brief Get the internal entity handle.
     * @return The stored entity handle.
     */
    EHandle get_toHandle() property
    {
        this.Valid;
        return this.m_EHandle;
    }

    /**
     * @brief Resolve the wrapped entity interface.
     * @return The wrapped entity, or null when the handle is invalid.
     */
    CBaseEntity@ get_toEntity() property
    {
        if( this.Valid && this.m_CBaseEntity is null )
        {
            @this.m_CBaseEntity = this.m_EHandle.GetEntity();
        }
        return this.m_CBaseEntity;
    }

    CBaseEntity@ opImplConv()
    {
        return this.toEntity;
    }

    /**
     * @brief Get the wrapped entity's edict index.
     * @return The edict index, or -1 when the handle is invalid.
     */
    int get_Index() property
    {
        CBaseEntity@ entity = this.toEntity;

        if( entity !is null )
        {
            return entity.entindex();
        }
        return -1;
    }
}
