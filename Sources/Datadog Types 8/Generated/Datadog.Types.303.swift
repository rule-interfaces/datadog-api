public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestVersionDiffPatchDiff: Hashable, Sendable, JSON.Coded {
        public var changeText: String?
        public var operation: String?

        public init(changeText: String? = nil, operation: String? = nil) {
            self.changeText = changeText
            self.operation = operation
        }
    }
}
