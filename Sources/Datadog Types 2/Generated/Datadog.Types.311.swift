public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerImageVulnerabilities: Hashable, Sendable, JSON.Coded {
        public var assetId: String?
        public var critical: Int64?
        public var high: Int64?
        public var low: Int64?
        public var medium: Int64?
        public var none: Int64?
        public var unknown: Int64?

        public init(assetId: String? = nil, critical: Int64? = nil, high: Int64? = nil, low: Int64? = nil, medium: Int64? = nil, none: Int64? = nil, unknown: Int64? = nil) {
            self.assetId = assetId
            self.critical = critical
            self.high = high
            self.low = low
            self.medium = medium
            self.none = none
            self.unknown = unknown
        }
    }
}
