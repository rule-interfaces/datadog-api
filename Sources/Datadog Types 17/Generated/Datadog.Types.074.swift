public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListScorecardsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ScorecardListResponseData]

        public init(data: [Datadog.ScorecardListResponseData]) {
            self.data = data
        }
    }
}
