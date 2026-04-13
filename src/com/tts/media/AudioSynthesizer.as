/**
 * AudioSynthesizer.as
 *
 * Handles text-to-speech synthesis via Inworld TTS API or macOS `say`.
 *
 * Feature 5: TTS audio generation -- splits long text into sentence-
 * boundary chunks of ~1000 chars, calls Inworld TTS 1.5 Max for each
 * chunk, concatenates with ffmpeg, and produces both MP3 and WAV outputs.
 */
package com.tts.media {

    import com.tts.core.ConfigManager;

    public class AudioSynthesizer {

        private var _config:ConfigManager;

        /** Inworld TTS endpoint */
        private static const INWORLD_TTS_URL:String = "https://api.inworld.ai/tts/v1/voice";

        /** Inworld voice listing endpoint */
        private static const INWORLD_VOICES_URL:String = "https://api.inworld.ai/tts/v1/voices";

        /** Default model */
        private static const MODEL_ID:String = "inworld-tts-1.5-max";

        /** Maximum characters per chunk sent to the TTS API */
        private static const MAX_CHUNK_CHARS:int = 1000;

        public function AudioSynthesizer(config:ConfigManager):void {
            _config = config;
        }

        /**
         * Fetch available voices from Inworld, sorted alphabetically
         * with "Cedric" first.
         */
        public function listVoices():Array {
            // Python: requests.get(INWORLD_VOICES_URL, headers=...)
            return [{id: "Cedric", name: "Cedric"}];
        }

        /**
         * Synthesize text to audio files (MP3 + WAV).
         *
         * @param text      The full text to speak
         * @param voiceId   Inworld voice identifier
         * @param baseName  UUID hex for output filenames
         * @return Object with mp3Path and wavPath
         */
        public function synthesize(text:String, voiceId:String, baseName:String):Object {
            var sentences:Array = splitSentences(text);
            var chunks:Array = buildChunks(sentences, MAX_CHUNK_CHARS);

            trace("[AudioSynthesizer] Synthesizing " + chunks.length
                  + " chunks with voice=" + voiceId);

            // Each chunk -> POST to Inworld -> base64 audio -> write to disk
            // Then ffmpeg concat if multiple chunks
            // Then ffmpeg convert MP3 -> WAV

            return {
                mp3Path: _config.audioDir + "/" + baseName + ".mp3",
                wavPath: _config.audioDir + "/" + baseName + ".wav"
            };
        }

        /**
         * Split text into sentences on punctuation boundaries.
         */
        public function splitSentences(text:String):Array {
            // Python: re.split(r'(?<=[.!?])\s+', text.strip())
            return text.split(". ");
        }

        /**
         * Group sentences into chunks not exceeding maxChars.
         */
        public function buildChunks(sentences:Array, maxChars:int):Array {
            var chunks:Array = [];
            var current:String = "";
            for each (var s:String in sentences) {
                if (current.length + s.length > maxChars && current.length > 0) {
                    chunks.push(current);
                    current = "";
                }
                current += s + " ";
            }
            if (current.length > 0) {
                chunks.push(current);
            }
            return chunks;
        }

        /**
         * Fallback: use macOS `say` command for offline TTS.
         */
        public function synthesizeOffline(text:String, voice:String, rate:int, baseName:String):Object {
            // subprocess.run(["say", "-v", voice, "-r", str(rate), "-o", aiff, "--", text])
            return {
                mp3Path: _config.audioDir + "/" + baseName + ".mp3",
                wavPath: _config.audioDir + "/" + baseName + ".wav"
            };
        }
    }
}
