public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoTransitionAssignedCases: Hashable, Sendable, JSON.Coded {
        public var autoTransitionAssignedCasesOnSelfAssigned: Bool?

        public init(autoTransitionAssignedCasesOnSelfAssigned: Bool? = nil) {
            self.autoTransitionAssignedCasesOnSelfAssigned = autoTransitionAssignedCasesOnSelfAssigned
        }
    }
}
