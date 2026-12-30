public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityEntityRiskScoresResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityEntityRiskScore]
        public var meta: Datadog.SecurityEntityRiskScoresMeta

        public init(data: [Datadog.SecurityEntityRiskScore], meta: Datadog.SecurityEntityRiskScoresMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
