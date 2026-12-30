public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomCostListResponseMeta: Hashable, Sendable, JSON.Coded {
        public var countByStatus: [String: Int64]?
        public var providers: [String]?
        public var totalFilteredCount: Int64?
        public var version: String?

        public init(countByStatus: [String: Int64]? = nil, providers: [String]? = nil, totalFilteredCount: Int64? = nil, version: String? = nil) {
            self.countByStatus = countByStatus
            self.providers = providers
            self.totalFilteredCount = totalFilteredCount
            self.version = version
        }
    }
}
