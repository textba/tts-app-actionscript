/**
 * FrontendController.as
 *
 * Coordinates client-side interaction modes and the PWA lifecycle.
 *
 * Feature 10: Multi-mode frontend controller -- manages four UI modes
 * (Type Text, Upload Image, Ask AI, Code Walkthrough), the image
 * cropper workflow, debug logging, and service worker registration.
 *
 * This class mirrors the logic in static/app.js but expressed in
 * ActionScript 3.0 class form.
 */
package com.tts.ui {

    import flash.events.Event;
    import flash.events.MouseEvent;

    public class FrontendController {

        /** The four supported input modes */
        public static const MODE_TEXT:String  = "text";
        public static const MODE_IMAGE:String = "image";
        public static const MODE_AI:String    = "ai";
        public static const MODE_CODE:String  = "code";

        private var _currentMode:String;
        private var _uploadedImagePath:String;
        private var _cropper:Object;  // CropperJS instance in browser

        public function FrontendController():void {
            _currentMode = MODE_TEXT;
            _uploadedImagePath = null;
            _cropper = null;
        }

        /**
         * Initialize tab switching, attach event listeners, load history.
         */
        public function initialize():void {
            trace("[FrontendController] Initialized, mode=" + _currentMode);
        }

        /**
         * Switch the active mode tab and show/hide corresponding panels.
         */
        public function switchMode(mode:String):void {
            _currentMode = mode;
            // Show modeText / modeImage / modeAi / modeCode panels
            // Update "Generate Video" vs "Generate Audio" button label
            trace("[FrontendController] Switched to mode: " + mode);
        }

        /**
         * Get the text to be synthesized based on the current mode.
         */
        public function getTextForSynthesis():String {
            switch (_currentMode) {
                case MODE_TEXT:  return "";  // from textarea#text
                case MODE_IMAGE: return "";  // from textarea#imageText
                case MODE_AI:    return "";  // from textarea#aiAnswer
                default:         return "";
            }
        }

        /**
         * Handle image upload: show cropper, extract text via OCR endpoint.
         */
        public function onImageUpload(file:Object):void {
            // Create CropperJS instance on the image preview
            // User can crop or skip crop
            // POST /ocr with FormData -> populate imageText textarea
        }

        /**
         * Handle the "Generate" button click:
         *   - Gather text from the active mode
         *   - POST /synthesize with engine, voice, orientation, resolution
         *   - If video_url in response: show video player
         *   - Otherwise: show audio player
         */
        public function onGenerate():void {
            trace("[FrontendController] Generating for mode=" + _currentMode);
        }

        /**
         * Append a timestamped message to the debug log panel.
         */
        public function debugLog(msg:String):void {
            var ts:String = new Date().toLocaleTimeString();
            trace("[" + ts + "] " + msg);
        }

        /**
         * Register the service worker for PWA offline support.
         */
        public function registerServiceWorker():void {
            // JavaScript: navigator.serviceWorker.register("/static/sw.js")
        }

        public function get currentMode():String {
            return _currentMode;
        }
    }
}
