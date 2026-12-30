public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var definition: Datadog.SecurityMonitoringDatasetDefinition
        public var description: String?
        public var version: Int64?

        public init(definition: Datadog.SecurityMonitoringDatasetDefinition, description: String? = nil, version: Int64? = nil) {
            self.definition = definition
            self.description = description
            self.version = version
        }
    }
}
