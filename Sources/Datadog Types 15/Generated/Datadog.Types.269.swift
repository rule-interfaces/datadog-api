public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultSubStep: Hashable, Sendable, JSON.Coded {
        public var level: Int64?
        public var parentStep: Datadog.SyntheticsTestResultParentStep?
        public var parentTest: Datadog.SyntheticsTestResultParentTest?

        public init(level: Int64? = nil, parentStep: Datadog.SyntheticsTestResultParentStep? = nil, parentTest: Datadog.SyntheticsTestResultParentTest? = nil) {
            self.level = level
            self.parentStep = parentStep
            self.parentTest = parentTest
        }
    }
}
