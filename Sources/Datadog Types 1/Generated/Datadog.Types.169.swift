public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssigneeResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var assigneeId: String?

        public init(assigneeId: String? = nil) {
            self.assigneeId = assigneeId
        }
    }
}
