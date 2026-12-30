import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsAssertionJSONPathTargetTarget: Hashable, Sendable, JSON.Coded {
        @Named("elementsOperator")
        public var elementsOperator: String?
        @Named("jsonPath")
        public var jsonPath: String?
        public var `operator`: String?
        @Named("targetValue")
        public var targetValue: Datadog.SyntheticsAssertionTargetValue?

        public init(elementsOperator: String? = nil, jsonPath: String? = nil, operator: String? = nil, targetValue: Datadog.SyntheticsAssertionTargetValue? = nil) {
            self.elementsOperator = elementsOperator
            self.jsonPath = jsonPath
            self.`operator` = `operator`
            self.targetValue = targetValue
        }
    }
}
