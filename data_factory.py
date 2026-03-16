import os
import json
import asyncio
import google.generativeai as genai
from typing import List, Dict
from pydantic import BaseModel

# --- VOLO CONTENT FACTORY V3 ---
# Focus: High-Utility, Persona-Driven, Meditative Content.

class SentencePair(BaseModel):
    text: str
    tr: str

class WordEntry(BaseModel):
    word: str
    translations: Dict[str, str]
    rank: int
    context: str
    sentences: List[SentencePair]

genai.configure(api_key=os.getenv("GEMINI_API_KEY"))
model = genai.GenerativeModel('gemini-1.5-flash', generation_config={"response_mime_type": "application/json"})

async def fetch_high_utility_batch(lang_name: str, lang_code: str, start_rank: int, end_rank: int, persona: str) -> List[dict]:
    prompt = f"""
    Generate the top {end_rank - start_rank + 1} high-frequency words for {lang_name} (Rank {start_rank} to {end_rank}).
    User Persona: {persona} (IMPORTANT: If Developer, prioritize workplace/tech contexts).
    
    For each word:
    1. Turkish translation ('tr').
    2. Two 'Street Smart' A2-B1 level sentences related to {persona} or daily life in {lang_name} speaking countries.
    
    Return JSON format: 
    {{
        "data": [
            {{
                "word": "string",
                "translations": {{"tr": "string"}},
                "rank": int,
                "context": "string",
                "sentences": [{{"text": "...", "tr": "..."}}, {{"text": "...", "tr": "..."}}]
            }}
        ]
    }}
    """
    try:
        response = await model.generate_content_async(prompt)
        return json.loads(response.text).get('data', [])
    except Exception as e:
        print(f"Error fetching {lang_name} batch: {e}")
        return []

async def main():
    target_languages = [
        {"name": "English", "code": "en"},
        {"name": "German", "code": "de"},
        {"name": "Dutch", "code": "nl"}
    ]
    persona = "Software Developer" # Default for now
    final_dataset = []

    for lang in target_languages:
        print(f"[*] Generating 300 words for {lang['name']}...")
        # To avoid massive token usage in one go, we do batches of 30
        for r in range(1, 301, 30):
            print(f"    - Processing Ranks {r} to {r+29}")
            batch = await fetch_high_utility_batch(lang['name'], lang['code'], r, r+29, persona)
            # Add language code to each entry
            for entry in batch:
                entry['language_code'] = lang['code']
            final_dataset.extend(batch)
            await asyncio.sleep(1) # Breath for Rate Limit

    output_path = os.path.join("mobile", "assets", "data", "core_300.json")
    os.makedirs(os.path.dirname(output_path), exist_ok=True)
    
    with open(output_path, "w", encoding="utf-8") as f:
        json.dump({"version": "2.0.0", "data": final_dataset}, f, ensure_ascii=False, indent=2)
    
    print(f"[!] SUCCESS: {len(final_dataset)} words exported to {output_path}")

if __name__ == "__main__":
    asyncio.run(main())
