public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultCdnResource: Hashable, Sendable, JSON.Coded {
        public var cdn: Datadog.SyntheticsTestResultCdnProviderInfo?
        public var resolvedIp: String?
        public var timestamp: Int64?
        public var timings: JSON?

        public init(cdn: Datadog.SyntheticsTestResultCdnProviderInfo? = nil, resolvedIp: String? = nil, timestamp: Int64? = nil, timings: JSON? = nil) {
            self.cdn = cdn
            self.resolvedIp = resolvedIp
            self.timestamp = timestamp
            self.timings = timings
        }
    }
}
