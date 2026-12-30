public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_21
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTodoListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.IncidentTodoResponseData]
        public var included: [Datadog.User]?
        public var meta: Datadog.IncidentResponseMeta?

        public init(data: [Datadog.IncidentTodoResponseData], included: [Datadog.User]? = nil, meta: Datadog.IncidentResponseMeta? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
