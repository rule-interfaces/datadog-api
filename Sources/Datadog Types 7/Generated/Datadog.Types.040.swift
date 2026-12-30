public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        public var tags: [String]?

        public init(description: String? = nil, name: String? = nil, tags: [String]? = nil) {
            self.description = description
            self.name = name
            self.tags = tags
        }
    }
}
