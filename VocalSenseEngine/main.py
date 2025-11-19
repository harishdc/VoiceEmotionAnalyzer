from fastapi import FastAPI, UploadFile, File
import tempfile
import whisper
from transformers import pipeline

app = FastAPI()

# Load Whisper model
whisper_model = whisper.load_model("small")  # use "tiny" for faster performance

# Load Emotion Model
emotion_model = pipeline(
    "text-classification",
    model="j-hartmann/emotion-english-distilroberta-base"
)

def confidence_message(conf):
    if conf >= 0.90:
        return "Emotion detection is highly accurate."
    elif conf >= 0.70:
        return "Emotion is likely correct."
    elif conf >= 0.50:
        return "Emotion is moderately confident."
    elif conf >= 0.25:
        return "Low confidence. Try speaking clearly."
    else:
        return "Very low confidence. Emotion unclear."

@app.post("/analyze/")
async def analyze_audio(file: UploadFile = File(...)):

    # Save incoming audio file
    with tempfile.NamedTemporaryFile(delete=False, suffix=".wav") as tmp:
        audio_data = await file.read()
        tmp.write(audio_data)
        file_path = tmp.name

    # Whisper transcription
    transcription_data = whisper_model.transcribe(file_path)
    text = transcription_data["text"]

    # Emotion detection
    emotion_info = emotion_model(text)[0]
    emotion = emotion_info["label"]
    confidence = float(emotion_info["score"])

    # Log confidence for graph viewer
    with open("confidence_log.txt", "a") as f:
        f.write(str(confidence) + "\n")

    return {
        "transcription": text,
        "emotion": emotion,
        "confidence": confidence,
        "message": confidence_message(confidence)
    }
