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

#include "Handle"
#include "Handle/core"

/**
 * @brief Safe wrapper around an entity handle and every AngelScript interface.
 *
 * This is the fully featured wrapper. Specialized wrappers under Handle:: only
 * inherit the mixins they need, keeping their instance size and reset cost low.
 */
class Entity :
    Handle,
    Handle::ASMEdict,
    Handle::ASMEntvars,
    Handle::ASMScriptEntity,
    Handle::ASMDelay,
    Handle::ASMAnimating,
    Handle::ASMToggle,
    Handle::ASMMonster,
    Handle::ASMPlayer,
    Handle::ASMGrenade,
    Handle::ASMCineMonster,
    Handle::ASMPlayerItem,
    Handle::ASMPlayerWeapon,
    Handle::ASMPlayerAmmo,
    Handle::ASMButton,
    Handle::ASMDoor,
    Handle::ASMItem,
    Handle::ASMItemInventory,
    Handle::ASMSprite,
    Handle::ASMPathTrack,
    Handle::ASMTank,
    Handle::ASMGib,
    Handle::ASMBeam,
    Handle::ASMLaser
{
    Entity()
    {
    }

    Entity( Entity&in handle )
    {
        this.SetEntity( handle.toHandle );
    }

    Entity( CBaseEntity@ handle )
    {
        this.SetEntity( handle );
    }

    Entity( edict_t@ handle )
    {
        this.SetEntity( g_EntityFuncs.Instance( handle ) );
    }

    Entity( int handle )
    {
        this.SetEntity( g_EntityFuncs.Instance( handle ) );
    }

    Entity( EHandle handle )
    {
        this.SetEntity( handle );
    }

    bool opEquals( Entity@&in other )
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
     * @brief Clean up all handles for reuse.
     */
    void Clear()
    {
        Handle::Clear();
        @this.m_edict = null;
        @this.m_entvars = null;
        @this.m_ScriptClass = null;
        @this.m_CBaseDelay = null;
        @this.m_CBaseAnimating = null;
        @this.m_CBaseToggle = null;
        @this.m_CBaseMonster = null;
        @this.m_CBasePlayer = null;
        @this.m_Grenade = null;
        @this.m_CBaseCineMonster = null;
        @this.m_CBasePlayerItem = null;
        @this.m_CBasePlayerWeapon = null;
        @this.m_CBasePlayerAmmo = null;
        @this.m_CBaseButton = null;
        @this.m_CBaseDoor = null;
        @this.m_Item = null;
        @this.m_ItemInventory = null;
        @this.m_Sprite = null;
        @this.m_PathTrack = null;
        @this.m_CBaseTank = null;
        @this.m_Gib = null;
        @this.m_Beam = null;
        @this.m_Laser = null;
    }
}
