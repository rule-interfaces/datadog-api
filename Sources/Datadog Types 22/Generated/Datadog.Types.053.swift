public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityEntityRiskScoreResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityEntityRiskScore

        public init(data: Datadog.SecurityEntityRiskScore) {
            self.data = data
        }
    }
}
