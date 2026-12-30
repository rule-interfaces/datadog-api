public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultStepAssertionResult: Hashable, Sendable, JSON.Coded {
        public var actual: JSON?
        public var checkType: String?
        public var expected: JSON?
        public var hasSecureVariables: Bool?

        public init(actual: JSON? = nil, checkType: String? = nil, expected: JSON? = nil, hasSecureVariables: Bool? = nil) {
            self.actual = actual
            self.checkType = checkType
            self.expected = expected
            self.hasSecureVariables = hasSecureVariables
        }
    }
}
