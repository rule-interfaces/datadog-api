public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.Team?
        public var included: [Datadog.TeamIncluded]?

        public init(data: Datadog.Team? = nil, included: [Datadog.TeamIncluded]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
