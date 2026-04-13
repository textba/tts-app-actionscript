/**
 * TTSApplication.as
 *
 * Main entry point for the Text-to-Speech application.
 * Demonstrates ActionScript 3.0 class structure wrapping
 * a Flask-based backend on port 5077.
 *
 * Feature 1: Application bootstrap and configuration loading.
 */
package com.tts.core {

    import com.tts.core.ConfigManager;
    import com.tts.core.RouteRegistry;
    import com.tts.media.AudioSynthesizer;
    import com.tts.media.VideoRenderer;
    import com.tts.ai.AIAssistant;
    import com.tts.ui.TemplateEngine;

    public class TTSApplication {

        private var _config:ConfigManager;
        private var _routes:RouteRegistry;
        private var _synthesizer:AudioSynthesizer;
        private var _renderer:VideoRenderer;
        private var _ai:AIAssistant;
        private var _templateEngine:TemplateEngine;
        private var _port:int;
        private var _host:String;

        public function TTSApplication(host:String = "0.0.0.0", port:int = 5077):void {
            _host = host;
            _port = port;
            _config = new ConfigManager();
            _routes = new RouteRegistry();
            _synthesizer = new AudioSynthesizer(_config);
            _renderer = new VideoRenderer(_config);
            _ai = new AIAssistant(_config);
            _templateEngine = new TemplateEngine();
        }

        /**
         * Initialize the application: load .env, register all routes,
         * create required directories.
         */
        public function initialize():void {
            _config.loadEnvironment(".env");
            _routes.registerAll(this);
            trace("[TTSApplication] Initialized on " + _host + ":" + _port);
        }

        /**
         * Start the Flask server.
         * In the real implementation this delegates to app.py.
         */
        public function run():void {
            trace("[TTSApplication] Server running at http://" + _host + ":" + _port);
            // Flask handles the actual event loop
        }

        public function get config():ConfigManager {
            return _config;
        }

        public function get synthesizer():AudioSynthesizer {
            return _synthesizer;
        }

        public function get renderer():VideoRenderer {
            return _renderer;
        }

        public function get ai():AIAssistant {
            return _ai;
        }

        public function get port():int {
            return _port;
        }
    }
}
