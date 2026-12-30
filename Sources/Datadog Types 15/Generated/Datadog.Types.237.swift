import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsAssertionXPathTargetTarget: Hashable, Sendable, JSON.Coded {
        public var `operator`: String?
        @Named("targetValue")
        public var targetValue: Datadog.SyntheticsAssertionTargetValue?
        @Named("xPath")
        public var xPath: String?

        public init(operator: String? = nil, targetValue: Datadog.SyntheticsAssertionTargetValue? = nil, xPath: String? = nil) {
            self.`operator` = `operator`
            self.targetValue = targetValue
            self.xPath = xPath
        }
    }
}
