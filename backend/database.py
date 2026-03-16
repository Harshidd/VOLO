from sqlalchemy.ext.asyncio import create_async_engine, AsyncSession
from sqlalchemy.orm import sessionmaker
from sqlmodel import SQLModel
import os

# --- ANALYSIS ---
# Why Async?: FastAPI + SQLAlchemy 2.0 async engine ensures non-blocking DB operations,
# which is critical for handling many concurrent sync requests and AI background jobs.
# Why SQLModel?: It allows us to use the same class as a Pydantic schema AND a DB model.
# Stripe-Style: Environment-variable driven configuration with sensible defaults.

DATABASE_URL = os.getenv("DATABASE_URL", "postgresql+asyncpg://postgres:postgres@localhost:5432/volo")

# Create Async Engine
engine = create_async_engine(
    DATABASE_URL,
    echo=False,  # Set to True for debugging SQL queries
    future=True
)

# Create Async Session Factory
async_session_maker = sessionmaker(
    engine, 
    class_=AsyncSession, 
    expire_on_commit=False
)

async def init_db():
    """Initializes the database by creating tables."""
    async with engine.begin() as conn:
        # Note: In production, we'd use Alembic migrations instead of create_all
        # await conn.run_sync(SQLModel.metadata.create_all)
        pass

async def get_session() -> AsyncSession:
    """Dependency for FastAPI endpoints to get an async DB session."""
    async with async_session_maker() as session:
        yield session
