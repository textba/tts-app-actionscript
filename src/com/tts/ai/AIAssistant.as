/**
 * AIAssistant.as
 *
 * Handles AI-powered question answering and code narration
 * via the OpenAI GPT-4o API.
 *
 * Feature 8: AI question answering -- accepts a question with an
 * optional target character count or duration, builds a system
 * prompt requesting that length, calls GPT-4o, and saves the
 * result to history.
 */
package com.tts.ai {

    import com.tts.core.ConfigManager;
    import com.tts.core.HistoryManager;

    public class AIAssistant {

        private var _config:ConfigManager;
        private var _history:HistoryManager;

        /** Approximate characters spoken per second */
        private static const CHARS_PER_SECOND:int = 15;

        /** Default target response length */
        private static const DEFAULT_TARGET_CHARS:int = 1700;

        /** Bounds for target character count */
        private static const MIN_CHARS:int = 200;
        private static const MAX_CHARS:int = 20000;

        public function AIAssistant(config:ConfigManager):void {
            _config = config;
            _history = new HistoryManager(config.historyFile);
        }

        /**
         * Answer a user question with GPT-4o.
         *
         * @param question       The user's question
         * @param targetChars    Desired response length in characters (optional)
         * @param targetDuration Desired speech duration in seconds (optional)
         * @return The AI-generated answer text
         */
        public function askQuestion(
            question:String,
            targetChars:int = 0,
            targetDuration:int = 0
        ):String {
            if (targetDuration > 0) {
                targetChars = targetDuration * CHARS_PER_SECOND;
            }
            if (targetChars <= 0) {
                targetChars = DEFAULT_TARGET_CHARS;
            }
            targetChars = Math.max(MIN_CHARS, Math.min(targetChars, MAX_CHARS));

            var systemPrompt:String =
                "You are a helpful assistant. Provide detailed, thorough answers suitable "
                + "for being read aloud as speech. Your response must be approximately "
                + targetChars + " characters long. Elaborate with examples, context, and "
                + "explanation to reach the target length. Do not use markdown, bullet points, "
                + "or special formatting.";

            trace("[AIAssistant] Asking GPT-4o, target " + targetChars + " chars");

            // Python: openai.OpenAI(api_key=...).chat.completions.create(...)
            var answer:String = "";  // filled by Python

            // Save to history
            _history.addEntry(generateId(), question, answer, targetChars);

            return answer;
        }

        /**
         * Generate a narrated code walkthrough.
         * Reads app.py, sends to GPT-4o with a narration system prompt,
         * returns the narration text (~3000 chars for a 2-3 min video).
         */
        public function generateCodeNarration(codePath:String):String {
            var systemPrompt:String =
                "You are narrating a code walkthrough video. The viewer is watching "
                + "syntax-highlighted Python code scroll by on screen. Describe what the "
                + "code does section by section, as if you're presenting it. Be engaging "
                + "and clear. Do not use markdown or special formatting. Speak naturally "
                + "as if talking to a developer watching the video. Your response should "
                + "be approximately 3000 characters to create a roughly 2-3 minute video.";

            trace("[AIAssistant] Generating code narration for: " + codePath);
            // Python: client.chat.completions.create(model="gpt-4o", messages=[...])
            return "";
        }

        private function generateId():String {
            // Python: uuid.uuid4().hex[:8]
            return "00000000";
        }
    }
}
