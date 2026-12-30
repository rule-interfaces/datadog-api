public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentAIPostmortemResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentAIPostmortemDataResponse

        public init(data: Datadog.IncidentAIPostmortemDataResponse) {
            self.data = data
        }
    }
}
