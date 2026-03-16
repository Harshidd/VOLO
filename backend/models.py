from datetime import datetime
from typing import Optional, List
from uuid import UUID, uuid4
from sqlmodel import SQLModel, Field, Relationship

# --- ANALYSIS ---
# DRY (Don't Repeat Yourself): Using 'BaseSyncModel' as a mixin to handle fields 
# required for the offline-first sync logic (ID, timestamps, soft-delete).
# SQLModel Specifics: 'table=True' marks the class as a DB table, 
# while classes without it act as pure Pydantic schemas.

class BaseSyncModel(SQLModel):
    id: UUID = Field(default_factory=uuid4, primary_key=True)
    created_at: datetime = Field(default_factory=datetime.utcnow)
    updated_at: datetime = Field(default_factory=datetime.utcnow)
    is_deleted: bool = Field(default=False)

# 1. USER Model
class User(BaseSyncModel, table=True):
    __tablename__ = "users"
    email: str = Field(unique=True, index=True)
    password_hash: str
    user_persona: str = Field(default="general")
    last_sync_at: datetime = Field(default_factory=datetime.utcnow)
    
    # Relationships
    progress: List["UserProgress"] = Relationship(back_populates="user")

# 2. WORD Model
class Word(BaseSyncModel, table=True):
    __tablename__ = "words"
    word: str = Field(index=True)
    translation: str
    frequency_rank: Optional[int] = Field(default=None)
    language_code: str = Field(max_length=10)
    
    # Relationships
    sentences: List["Sentence"] = Relationship(back_populates="word")
    user_progress: List["UserProgress"] = Relationship(back_populates="word")

# 3. CONTEXT Model
class Context(BaseSyncModel, table=True):
    __tablename__ = "contexts"
    name: str = Field(unique=True)
    
    # Relationships
    sentences: List["Sentence"] = Relationship(back_populates="context")

# 4. SENTENCE Model
class Sentence(BaseSyncModel, table=True):
    __tablename__ = "sentences"
    word_id: UUID = Field(foreign_key="words.id")
    context_id: Optional[UUID] = Field(default=None, foreign_key="contexts.id")
    persona_tag: Optional[str] = None
    text: str
    translation: str
    
    # Relationships
    word: Word = Relationship(back_populates="sentences")
    context: Optional[Context] = Relationship(back_populates="sentences")

# 5. USER PROGRESS Model (SM-2 Logic)
class UserProgress(BaseSyncModel, table=True):
    __tablename__ = "user_progress"
    user_id: UUID = Field(foreign_key="users.id")
    word_id: UUID = Field(foreign_key="words.id")
    
    # SM-2 Metrics
    interval: int = Field(default=0)
    ease_factor: float = Field(default=2.5)
    repetitions: int = Field(default=0)
    next_review: datetime = Field(default_factory=datetime.utcnow)
    last_reviewed: Optional[datetime] = None

    # Constraint: One progress record per user/word
    # In SQLModel, unique constraints are defined in table_args
    # but we'll stick to clear field definitions for now to match schema.sql.

    # Relationships
    user: User = Relationship(back_populates="progress")
    word: Word = Relationship(back_populates="user_progress")
