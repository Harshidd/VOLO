import os
import json
import google.generativeai as genai
from pydantic import BaseModel
from typing import List, Optional

# --- VOLO ENGINE V2 ---
# Goal: High-utility Daily phrases + Persona-driven adaptive examples.

class SentencePair(BaseModel):
    text: str
    tr: str

class WordContent(BaseModel):
    word: str
    translation: str
    context: str
    persona_tailored: bool
    examples: List[SentencePair]

class SurvivalStep(BaseModel):
    text: str
    tr: str
    speaker: str # 'Learner' or 'Native'

class SurvivalScenario(BaseModel):
    title: str
    category: str
    steps: List[SurvivalStep]

genai.configure(api_key=os.getenv("GEMINI_API_KEY"))
model = genai.GenerativeModel('gemini-1.5-flash', generation_config={"response_mime_type": "application/json"})

async def generate_persona_word(word: str, lang: str, persona: str) -> WordContent:
    """
    Generates word examples based on user persona. 
    Developer -> Jira/Code context.
    Tourist -> Airport/Street context.
    """
    prompt = f"""
    Target Word: {word}
    Language: {lang}
    User Persona: {persona} (IMPORTANT: If Developer, use tech/office metaphors if possible).
    
    Rules:
    - 2 natural sentences.
    - A2-B1 difficulty.
    - Street-smart language.
    """
    
    response = await model.generate_content_async(prompt)
    data = json.loads(response.text)
    return WordContent(**data)

async def generate_survival_scenarios(category: str, lang: str) -> List[SurvivalScenario]:
    """
    Generates 3-step 'Survival' dialogues.
    """
    prompt = f"""
    Create 3 distinct 'Street Survival' 3-step dialogues for {category} in {lang}.
    Examples: Asking for a bag, ordering specifically, asking for public transport help.
    Structure: Learner -> Native -> Learner.
    Return JSON List of SurvivalScenario.
    """
    response = await model.generate_content_async(prompt)
    return [SurvivalScenario(**x) for x in json.loads(response.text)]
