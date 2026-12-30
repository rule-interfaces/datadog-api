public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTransitionFormsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.IncidentTransitionFormDataResponse]

        public init(data: [Datadog.IncidentTransitionFormDataResponse]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTransitionFormResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentTransitionFormDataResponse

        public init(data: Datadog.IncidentTransitionFormDataResponse) {
            self.data = data
        }
    }
}
