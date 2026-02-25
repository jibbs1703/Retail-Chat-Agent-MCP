"""FastMCP instance, lifespan, tool registration, and tools UI. No business logic."""

from fastmcp import FastMCP


def create_app() -> FastMCP:
    """Build the FastMCP app with browser lifespan, all tools, and tools UI routes."""
    mcp = FastMCP(
        name="Retail Chat Agent MCP Server",
    )
    return mcp
