public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueStateChangeRelationships: Hashable, Sendable, JSON.Coded {
        public var author: Datadog.IssueStateChangeAuthorRelationship?

        public init(author: Datadog.IssueStateChangeAuthorRelationship? = nil) {
            self.author = author
        }
    }
}
