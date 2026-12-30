public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmCoverageAnalysis: Hashable, Sendable, JSON.Coded {
        public var configuredResourcesCount: Int64?
        public var coverage: Double?
        public var partiallyConfiguredResourcesCount: Int64?
        public var totalResourcesCount: Int64?

        public init(configuredResourcesCount: Int64? = nil, coverage: Double? = nil, partiallyConfiguredResourcesCount: Int64? = nil, totalResourcesCount: Int64? = nil) {
            self.configuredResourcesCount = configuredResourcesCount
            self.coverage = coverage
            self.partiallyConfiguredResourcesCount = partiallyConfiguredResourcesCount
            self.totalResourcesCount = totalResourcesCount
        }
    }
}
