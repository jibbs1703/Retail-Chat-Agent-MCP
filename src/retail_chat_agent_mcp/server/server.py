"""FastMCP instance, lifespan, tool registration, and tools UI. No business logic."""

from fastmcp import FastMCP

from ..core import MCPSettings
from ..logger import configure_logging, get_logger


def create_app() -> FastMCP:
    """Build the FastMCP app with browser lifespan, all tools, and tools UI routes."""
    mcp = FastMCP(
        name="Retail Chat Agent MCP Server",
    )
    return mcp


def main() -> None:
    """Run the Retail Chat Agent MCP server over HTTP."""
    settings = MCPSettings()
    configure_logging(level=settings.log_level, json=settings.log_json)
    logger = get_logger(__name__)
    logger.info(
        "Starting Retail Chat Agent MCP server",
        host=settings.mcp_host,
        port=settings.mcp_port,
    )
    mcp = create_app()
    mcp.run(
        transport="stdio",
        host=settings.mcp_host,
        port=settings.mcp_port,
    )


if __name__ == "__main__":
    main()
