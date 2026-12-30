public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentHandleAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var fields: Datadog.IncidentHandleAttributesFields?

        public init(name: String, fields: Datadog.IncidentHandleAttributesFields? = nil) {
            self.name = name
            self.fields = fields
        }
    }
}
