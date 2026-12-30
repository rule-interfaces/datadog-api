public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultDevice: Hashable, Sendable, JSON.Coded {
        public var browser: Datadog.SyntheticsTestResultDeviceBrowser?
        public var id: String?
        public var name: String?
        public var platform: Datadog.SyntheticsTestResultDevicePlatform?
        public var resolution: Datadog.SyntheticsTestResultDeviceResolution?
        public var type: String?

        public init(
            browser: Datadog.SyntheticsTestResultDeviceBrowser? = nil,
            id: String? = nil,
            name: String? = nil,
            platform: Datadog.SyntheticsTestResultDevicePlatform? = nil,
            resolution: Datadog.SyntheticsTestResultDeviceResolution? = nil,
            type: String? = nil
        ) {
            self.browser = browser
            self.id = id
            self.name = name
            self.platform = platform
            self.resolution = resolution
            self.type = type
        }
    }
}
