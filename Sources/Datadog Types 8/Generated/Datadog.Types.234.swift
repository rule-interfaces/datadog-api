public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultAssertionResult: Hashable, Sendable, JSON.Coded {
        public var actual: JSON?
        public var errorMessage: String?
        public var expected: JSON?
        public var `operator`: String?
        public var property: String?
        public var target: JSON?
        public var targetPath: String?
        public var targetPathOperator: String?
        public var type: String?
        public var valid: Bool?

        public init(
            actual: JSON? = nil,
            errorMessage: String? = nil,
            expected: JSON? = nil,
            operator: String? = nil,
            property: String? = nil,
            target: JSON? = nil,
            targetPath: String? = nil,
            targetPathOperator: String? = nil,
            type: String? = nil,
            valid: Bool? = nil
        ) {
            self.actual = actual
            self.errorMessage = errorMessage
            self.expected = expected
            self.`operator` = `operator`
            self.property = property
            self.target = target
            self.targetPath = targetPath
            self.targetPathOperator = targetPathOperator
            self.type = type
            self.valid = valid
        }
    }
}
