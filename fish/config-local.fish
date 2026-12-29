set -l ctx7_key (security find-generic-password -a "$USER" -s context7-api-key -w 2>/dev/null)
if test -n "$ctx7_key"
    set -gx CONTEXT7_API_KEY $ctx7_key
end

set -l opencode_api_key (security find-generic-password -a "$USER" -s opencode-api-key -w 2>/dev/null)
if test -n "$opencode_api_key"
    set -gx OPENCODE_API_KEY "$opencode_api_key"
end

set -l raycast_mcp_token (security find-generic-password -a "$USER" -s raycast-mcp-token -w 2>/dev/null)
if test -n "$raycast_mcp_token"
    set -gx RAYCAST_MCP_TOKEN "$raycast_mcp_token"
end

set -l omlx_api_key (security find-generic-password -a "$USER" -s omlx-api-key -w 2>/dev/null)
if test -n "$omlx_api_key"
    set -gx OMLX_API_KEY "$omlx_api_key"
end