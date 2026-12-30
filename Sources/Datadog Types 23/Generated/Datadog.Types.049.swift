public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentResponderResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentResponderDataResponse
        public var included: [Datadog.IncidentUserData]?

        public init(data: Datadog.IncidentResponderDataResponse, included: [Datadog.IncidentUserData]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
