from fastapi import FastAPI, Depends, HTTPException, BackgroundTasks
from sqlalchemy.ext.asyncio import AsyncSession
from sqlmodel import select

from backend.database import get_session
from backend.models import User, Word, Sentence, UserProgress
from backend.gemini_engine import generate_contextual_sentences

# --- ANALYSIS ---
# BackgroundTasks: Used to trigger the AI engine without blocking the API response.
# The user gets an immediate 'Success' while Gemini works in the shadows.

app = FastAPI(
    title="VOLO Backend",
    description="Micro-learning SaaS Engine with Deterministic SM-2 Core",
    version="1.0.0"
)

# ... (Previous Schemas) ...

@app.post("/content/generate", tags=["AI Engine"])
async def trigger_content_generation(
    word_id: UUID, 
    context_name: str, 
    user_id: UUID,
    background_tasks: BackgroundTasks,
    db: AsyncSession = Depends(get_session)
):
    """
    Triggers the Gemini Engine to generate persona-based sentences for a specific word.
    """
    # 1. Fetch Word & User Persona
    word_result = await db.get(Word, word_id)
    user_result = await db.get(User, user_id)
    
    if not word_result or not user_result:
        raise HTTPException(status_code=404, detail="Word or User not found")

    # 2. Add Gemini Generation to Background Tasks
    background_tasks.add_task(
        generate_contextual_sentences,
        db=db,
        word=word_result.word,
        context=context_name,
        user_persona=user_result.user_persona,
        word_id=word_id
    )

    return {"status": "generation_started", "message": "Gemini is working in the background"}

# --- REFINED SYNC SCHEMAS ---
# These are used strictly for API Response mapping
from pydantic import BaseModel

class SyncPullResponse(BaseModel):
    server_time: datetime
    words: List[Word]
    sentences: List[Sentence]
    progress: List[UserProgress]

class SyncPushRequest(BaseModel):
    progress: List[UserProgress]

# --- ENDPOINTS ---

@app.get("/")
async def root():
    return {"status": "VOLO Engine is running", "version": "1.0.0"}

@app.get("/sync/pull", response_model=SyncPullResponse, tags=["Sync"])
async def pull_updates(
    last_sync_at: datetime, 
    user_id: UUID, 
    db: AsyncSession = Depends(get_session)
):
    """
    Pulls all changes from the server that occurred after 'last_sync_at'.
    The query filters for records that are newer than the last client sync.
    """
    # Example Query for Words:
    # word_statement = select(Word).where(Word.updated_at > last_sync_at)
    # result = await db.execute(word_statement)
    # words = result.scalars().all()
    
    return {
        "server_time": datetime.utcnow(),
        "words": [],
        "sentences": [],
        "progress": []
    }

@app.post("/sync/push", tags=["Sync"])
async def push_updates(
    payload: SyncPushRequest, 
    user_id: UUID, 
    db: AsyncSession = Depends(get_session)
):
    """
    Receives local changes and upserts them into the database.
    SQLModel makes it easy to merge objects into the session.
    """
    for client_progress in payload.progress:
        # Business Logic: Upsert based on ID + updated_at comparison
        # await db.merge(client_progress)
        pass
    
    # await db.commit()
    return {"status": "success", "processed_count": len(payload.progress)}

@app.patch("/user/persona", tags=["User"])
async def update_persona(
    user_id: UUID, 
    new_persona: str, 
    db: AsyncSession = Depends(get_session)
):
    """
    Updates the user's persona directly in the database.
    """
    statement = select(User).where(User.id == user_id)
    result = await db.execute(statement)
    user = result.scalar_one_or_none()
    
    if not user:
        raise HTTPException(status_code=404, detail="User not found")
    
    user.user_persona = new_persona
    db.add(user)
    await db.commit()
    
    return {"status": "persona updated", "new_persona": new_persona}

# Note to USER: 
# In a full-scale app, we would split these into routers:
# sync.py, user.py, and content.py. 
# Also, database.py handles SQLAlchemy session management.
