public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationIncidentSeverityConfig: Hashable, Sendable, JSON.Coded {
        public var priorityMapping: [String: String]?

        public init(priorityMapping: [String: String]? = nil) {
            self.priorityMapping = priorityMapping
        }
    }
}
