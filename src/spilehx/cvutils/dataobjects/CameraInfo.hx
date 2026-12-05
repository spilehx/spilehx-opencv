package spilehx.cvutils.dataobjects;

import spilehx.cv.VideoCapture;

/** Snapshot of capture properties; unavailable values are null. Control units depend on the backend. */
class CameraInfo {
	public var frameWidth(default, null):Null<Int>;
	public var frameHeight(default, null):Null<Int>;
	public var fps(default, null):Null<Float>;
	public var fourcc(default, null):Null<String>;
	public var exposure(default, null):Null<Float>;
	public var gain(default, null):Null<Float>;
	public var focus(default, null):Null<Float>;
	public var brightness(default, null):Null<Float>;
	public var backend(default, null):Null<String>;

	public function new(capture:VideoCapture) {
		if (capture == null) {
			throw "CameraInfo :: capture cannot be null";
		}
		frameWidth = readDimension(capture, VideoCapture.CAP_PROP_FRAME_WIDTH);
		frameHeight = readDimension(capture, VideoCapture.CAP_PROP_FRAME_HEIGHT);
		fps = readProperty(capture, VideoCapture.CAP_PROP_FPS);
		if (fps != null && fps <= 0) {
			fps = null;
		}
		fourcc = readFourcc(capture);
		exposure = readProperty(capture, VideoCapture.CAP_PROP_EXPOSURE);
		gain = readProperty(capture, VideoCapture.CAP_PROP_GAIN);
		focus = readProperty(capture, VideoCapture.CAP_PROP_FOCUS);
		brightness = readProperty(capture, VideoCapture.CAP_PROP_BRIGHTNESS);
		backend = readBackend(capture);
	}

	static function readProperty(capture:VideoCapture, property:Int):Null<Float> {
		var value:Float = capture.getProperty(property);
		if (!Math.isFinite(value) || value == VideoCapture.CAP_PROP_UNKNOWN) {
			return null;
		}
		return value;
	}

	static function readDimension(capture:VideoCapture, property:Int):Null<Int> {
		var value:Null<Float> = readProperty(capture, property);
		if (value == null || value < 1) {
			return null;
		}
		return Std.int(value);
	}

	static function readFourcc(capture:VideoCapture):Null<String> {
		var value:Null<Float> = readProperty(capture, VideoCapture.CAP_PROP_FOURCC);
		if (value == null || value <= 0) {
			return null;
		}
		var code:Int = Std.int(value);
		return String.fromCharCode(code & 0xff)
			+ String.fromCharCode((code >>> 8) & 0xff)
			+ String.fromCharCode((code >>> 16) & 0xff)
			+ String.fromCharCode((code >>> 24) & 0xff);
	}

	static function readBackend(capture:VideoCapture):Null<String> {
		var value:Null<Float> = readProperty(capture, VideoCapture.CAP_PROP_BACKEND);
		if (value == null) {
			return null;
		}
		return switch (Std.int(value)) {
			case 200: "V4L2";
			case 300: "FIREWIRE";
			case 700: "DSHOW";
			case 800: "PVAPI";
			case 1000: "ANDROID";
			case 1100: "XIAPI";
			case 1200: "AVFOUNDATION";
			case 1400: "MSMF";
			case 1410: "WINRT";
			case 1500: "INTELPERC";
			case 1600: "OPENNI2";
			case 1610: "OPENNI2_ASUS";
			case 1620: "OPENNI2_ASTRA";
			case 1700: "GPHOTO2";
			case 1800: "GSTREAMER";
			case 1900: "FFMPEG";
			case 2000: "CV_IMAGES";
			case 2100: "ARAVIS";
			case 2200: "CV_MJPEG";
			case 2300: "INTEL_MFX";
			case 2400: "XINE";
			case 2500: "UEYE";
			case 2600: "OBSENSOR";
			default: null;
		};
	}
}
