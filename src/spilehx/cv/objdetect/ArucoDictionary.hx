package spilehx.cv.objdetect;

/** Predefined ArUco dictionaries supported by marker detection. */
enum abstract ArucoDictionary(Int) to Int {
    /** Fifty markers with a 4-by-4-bit payload. */
    var DICT_4X4_50 = 0;

    /** Fifty markers with a 5-by-5-bit payload. */
    var DICT_5X5_50 = 4;
}
