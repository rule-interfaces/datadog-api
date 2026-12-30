public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueStateChangeAuthorRelationship: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IssueUserReference

        public init(data: Datadog.IssueUserReference) {
            self.data = data
        }
    }
}
