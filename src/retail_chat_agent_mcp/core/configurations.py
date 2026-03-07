"""Configuration module for the retail chat agent MCP server."""

from functools import lru_cache

from pydantic_settings import BaseSettings


class MCPSettings(BaseSettings):
    """Settings for the retail chat agent MCP server."""

    server_name: str = "Retail Chat Agent MCP Server"
    mcp_host: str = "localhost"
    mcp_port: int = 8010
    log_level: str = "INFO"
    log_json: bool = False


@lru_cache
def get_settings() -> MCPSettings:
    """Get the settings for the retail chat agent MCP server."""
    return MCPSettings()
