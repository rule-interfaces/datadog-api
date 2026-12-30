public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTeamOwnersRelationship: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.IssueTeamReference]

        public init(data: [Datadog.IssueTeamReference]) {
            self.data = data
        }
    }
}
