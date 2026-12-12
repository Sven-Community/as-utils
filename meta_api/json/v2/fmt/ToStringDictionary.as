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

namespace meta_api
{
    namespace json
    {
        namespace v2
        {
            namespace fmt
            {
                /// Converts the object to a dictionary of pure strings.
                /// @param json The JSON object or array.
                /// @param dict Receives the converted dictionary.
                /// @param strict Require element values to match the target type when true.
                /// @param nested does nested calls to this sae method when a json value is of type object or array.
                bool ToStringDictionary( meta_api::json::v2::json@ json, dictionary@&out dict, bool strict = false, bool nested = false )
                {
                    if( json !is null )
                    {
                        switch( json.Type )
                        {
                            case meta_api::json::Type::Array:
                            case meta_api::json::Type::Object:
                            {
                                @dict = {};
                                uint length = json.Length();

                                for( uint ui = 0; ui < length; ui++ )
                                {
                                    meta_api::json::v2::json@ value = json.opIndex(ui);

                                    switch( value.Type )
                                    {
                                        case meta_api::json::Type::Array:
                                        case meta_api::json::Type::Object:
                                        {
                                            if( nested )
                                            {
                                                dictionary@ dict_child;
                                                ToStringDictionary( value, dict_child, strict, nested );
                                                dict[ value.Name ] = dict_child; // Make a copy.
                                            }
                                            continue;
                                        }
                                        case meta_api::json::Type::String:
                                        case meta_api::json::Type::Float:
                                        case meta_api::json::Type::Integer:
                                        case meta_api::json::Type::Boolean:
                                        {
                                            dict[ value.Name ] = value.ToString();
                                            continue;
                                        }
                                    }
                                }
                                return true;
                            }
                        }
                    }
                    return false;
                }
            } // fmt
        } // v2
    } // json
} // meta_api
