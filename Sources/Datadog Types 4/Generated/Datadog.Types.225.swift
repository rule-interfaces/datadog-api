public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCustomEvalConfigAssessmentCriteria: Hashable, Sendable, JSON.Coded {
        public var maxThreshold: Double?
        public var minThreshold: Double?
        public var passValues: [String]?
        public var passWhen: Bool?

        public init(maxThreshold: Double? = nil, minThreshold: Double? = nil, passValues: [String]? = nil, passWhen: Bool? = nil) {
            self.maxThreshold = maxThreshold
            self.minThreshold = minThreshold
            self.passValues = passValues
            self.passWhen = passWhen
        }
    }
}
