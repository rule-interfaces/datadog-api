public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssigneeResponseMeta: Hashable, Sendable, JSON.Coded {
        public var failures: [Datadog.AssignmentResult]?
        public var warnings: [Datadog.AssignmentResult]?

        public init(failures: [Datadog.AssignmentResult]? = nil, warnings: [Datadog.AssignmentResult]? = nil) {
            self.failures = failures
            self.warnings = warnings
        }
    }
}
