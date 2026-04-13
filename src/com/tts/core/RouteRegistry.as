/**
 * RouteRegistry.as
 *
 * Registers all Flask routes for the TTS application.
 *
 * Feature 3: HTTP route registration -- maps URL patterns to handler
 * methods across the synthesizer, AI, OCR, and history subsystems.
 */
package com.tts.core {

    import com.tts.core.TTSApplication;

    public class RouteRegistry {

        private var _routes:Array;

        public function RouteRegistry():void {
            _routes = [];
        }

        /**
         * Register all application routes.
         * Each entry maps a URL pattern + HTTP method to a handler.
         *
         * Routes:
         *   GET  /                  -> index page
         *   POST /synthesize        -> TTS audio + optional video
         *   POST /ask-ai            -> GPT-4o question answering
         *   POST /code-walkthrough  -> narrated code video
         *   GET  /history           -> list question history
         *   DELETE /history/<id>    -> remove a history entry
         *   POST /ocr              -> extract text from image
         *   GET  /static/audio/<n> -> serve generated media
         */
        public function registerAll(app:TTSApplication):void {
            addRoute("GET",    "/",                     "index");
            addRoute("POST",   "/synthesize",           "synthesize");
            addRoute("POST",   "/ask-ai",               "askAI");
            addRoute("POST",   "/code-walkthrough",     "codeWalkthrough");
            addRoute("GET",    "/history",              "getHistory");
            addRoute("DELETE", "/history/<item_id>",    "deleteHistory");
            addRoute("POST",   "/ocr",                  "ocr");
            addRoute("GET",    "/static/audio/<name>",  "serveAudio");
            trace("[RouteRegistry] Registered " + _routes.length + " routes");
        }

        private function addRoute(method:String, pattern:String, handler:String):void {
            _routes.push({method: method, pattern: pattern, handler: handler});
        }

        public function get routes():Array {
            return _routes.concat();  // return a copy
        }
    }
}
