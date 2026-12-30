public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTodoResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentTodoResponseData
        public var included: [Datadog.User]?

        public init(data: Datadog.IncidentTodoResponseData, included: [Datadog.User]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
