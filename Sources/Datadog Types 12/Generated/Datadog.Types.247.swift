public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationLabelValue: Hashable, Sendable, JSON.Coded {
        public var labelSchemaId: String
        public var value: Datadog.LLMObsAnnotationLabelValueValue
        public var assessment: Datadog.LLMObsAnnotationLabelValue.Assessment?
        public var reasoning: String?

        public init(labelSchemaId: String, value: Datadog.LLMObsAnnotationLabelValueValue, assessment: Datadog.LLMObsAnnotationLabelValue.Assessment? = nil, reasoning: String? = nil) {
            self.labelSchemaId = labelSchemaId
            self.value = value
            self.assessment = assessment
            self.reasoning = reasoning
        }
    }
}

extension Datadog.LLMObsAnnotationLabelValue.Assessment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pass": .pass
            case "fail": .fail
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pass: "pass"
        case .fail: "fail"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsAnnotationLabelValue {
    public enum Assessment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case other(String)
    }
}
