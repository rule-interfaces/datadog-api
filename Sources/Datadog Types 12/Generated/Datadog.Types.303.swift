public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationLabelValueResponse: Hashable, Sendable, JSON.Coded {
        public var labelSchemaId: String
        public var value: Datadog.LLMObsAnnotationLabelValueValue
        public var assessment: Datadog.LLMObsAnnotationLabelValueResponse.Assessment?
        public var nameWhenSaved: String?
        public var reasoning: String?
        public var type: Datadog.LLMObsAnnotationLabelValueResponse.TypeValue?

        public init(
            labelSchemaId: String,
            value: Datadog.LLMObsAnnotationLabelValueValue,
            assessment: Datadog.LLMObsAnnotationLabelValueResponse.Assessment? = nil,
            nameWhenSaved: String? = nil,
            reasoning: String? = nil,
            type: Datadog.LLMObsAnnotationLabelValueResponse.TypeValue? = nil
        ) {
            self.labelSchemaId = labelSchemaId
            self.value = value
            self.assessment = assessment
            self.nameWhenSaved = nameWhenSaved
            self.reasoning = reasoning
            self.type = type
        }
    }
}

extension Datadog.LLMObsAnnotationLabelValueResponse.Assessment {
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

extension Datadog.LLMObsAnnotationLabelValueResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "score": .score
            case "categorical": .categorical
            case "boolean": .boolean
            case "text": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .score: "score"
        case .categorical: "categorical"
        case .boolean: "boolean"
        case .text: "text"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsAnnotationLabelValueResponse {
    public enum Assessment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case other(String)
    }
}

extension Datadog.LLMObsAnnotationLabelValueResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case score
        case categorical
        case boolean
        case text
        case other(String)
    }
}
