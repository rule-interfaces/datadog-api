public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var resources: [Datadog.SecurityMonitoringBatchMigrationResourceCreateItem]
        public var description: String?
        public var name: String?
        public var tags: [String]?

        public init(resources: [Datadog.SecurityMonitoringBatchMigrationResourceCreateItem], description: String? = nil, name: String? = nil, tags: [String]? = nil) {
            self.resources = resources
            self.description = description
            self.name = name
            self.tags = tags
        }
    }
}
