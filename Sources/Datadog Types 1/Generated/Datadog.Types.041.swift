public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseUpdateDueDateAttributes: Hashable, Sendable, JSON.Coded {
        public var dueDate: String

        public init(dueDate: String) {
            self.dueDate = dueDate
        }
    }
}
