public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultDeviceBrowser: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var userAgent: String?
        public var version: String?

        public init(type: String? = nil, userAgent: String? = nil, version: String? = nil) {
            self.type = type
            self.userAgent = userAgent
            self.version = version
        }
    }
}
