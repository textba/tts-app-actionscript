/**
 * ConfigManager.as
 *
 * Manages environment variables and application configuration.
 *
 * Feature 2: Configuration management -- loads API keys from .env,
 * provides typed accessors for OPENAI_API_KEY, ELEVENLABS_API_KEY,
 * and INWORLD_API_KEY.
 */
package com.tts.core {

    public class ConfigManager {

        private var _envVars:Object;
        private var _audioDir:String;
        private var _historyFile:String;

        public function ConfigManager():void {
            _envVars = {};
            _audioDir = "static/audio";
            _historyFile = "question_history.json";
        }

        /**
         * Parse a .env file and populate internal key-value store.
         * Python-side: dotenv.load_dotenv() does the real work.
         */
        public function loadEnvironment(path:String):void {
            trace("[ConfigManager] Loading environment from: " + path);
            // In Python: load_dotenv() reads the file and sets os.environ
        }

        public function get openaiKey():String {
            return getVar("OPENAI_API_KEY");
        }

        public function get elevenlabsKey():String {
            return getVar("ELEVENLABS_API_KEY");
        }

        public function get inworldKey():String {
            return getVar("INWORLD_API_KEY");
        }

        public function get audioDir():String {
            return _audioDir;
        }

        public function get historyFile():String {
            return _historyFile;
        }

        public function get hasOpenAI():Boolean {
            return openaiKey != null && openaiKey.length > 0;
        }

        public function get hasInworld():Boolean {
            return inworldKey != null && inworldKey.length > 0;
        }

        private function getVar(name:String):String {
            return _envVars[name] || null;
        }
    }
}
