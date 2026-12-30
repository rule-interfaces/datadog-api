public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultStepsInfo: Hashable, Sendable, JSON.Coded {
        public var completed: Int64?
        public var errors: Int64?
        public var total: Int64?

        public init(completed: Int64? = nil, errors: Int64? = nil, total: Int64? = nil) {
            self.completed = completed
            self.errors = errors
            self.total = total
        }
    }
}
