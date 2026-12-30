public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestVersionActionMetadata: Hashable, Sendable, JSON.Coded {
        public var afterValue: JSON?
        public var beforeValue: JSON?
        public var diffPatches: [Datadog.SyntheticsTestVersionDiffPatches]?
        public var propertyPath: String?

        public init(afterValue: JSON? = nil, beforeValue: JSON? = nil, diffPatches: [Datadog.SyntheticsTestVersionDiffPatches]? = nil, propertyPath: String? = nil) {
            self.afterValue = afterValue
            self.beforeValue = beforeValue
            self.diffPatches = diffPatches
            self.propertyPath = propertyPath
        }
    }
}
