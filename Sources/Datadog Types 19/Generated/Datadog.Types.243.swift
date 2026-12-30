public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultRelationships: Hashable, Sendable, JSON.Coded {
        public var test: Datadog.SyntheticsTestResultRelationshipTest?

        public init(test: Datadog.SyntheticsTestResultRelationshipTest? = nil) {
            self.test = test
        }
    }
}
