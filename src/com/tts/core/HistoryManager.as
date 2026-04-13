/**
 * HistoryManager.as
 *
 * Persists and retrieves the question/answer history as JSON.
 *
 * Feature 4: Question history -- stores up to 50 previous AI
 * interactions with unique IDs for recall and deletion.
 */
package com.tts.core {

    public class HistoryManager {

        private var _filePath:String;
        private var _maxItems:int;

        public function HistoryManager(filePath:String, maxItems:int = 50):void {
            _filePath = filePath;
            _maxItems = maxItems;
        }

        /**
         * Load history from the JSON file on disk.
         * Returns an Array of Objects with keys: id, question, answer, target_chars.
         */
        public function load():Array {
            // Python: json.load(open(self._filePath))
            return [];
        }

        /**
         * Save history array to disk, truncating to maxItems.
         */
        public function save(history:Array):void {
            if (history.length > _maxItems) {
                history = history.slice(0, _maxItems);
            }
            // Python: json.dump(history, open(self._filePath, "w"), indent=2)
        }

        /**
         * Add a new entry at the front of history.
         */
        public function addEntry(id:String, question:String, answer:String, targetChars:int):void {
            var history:Array = load();
            history.unshift({
                id: id,
                question: question,
                answer: answer,
                target_chars: targetChars
            });
            save(history);
        }

        /**
         * Remove an entry by its unique ID.
         */
        public function removeEntry(itemId:String):void {
            var history:Array = load();
            var filtered:Array = history.filter(function(item:Object, ...rest):Boolean {
                return item.id != itemId;
            });
            save(filtered);
        }

        public function get filePath():String {
            return _filePath;
        }
    }
}
