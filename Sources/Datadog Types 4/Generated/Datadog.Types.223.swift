public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsLabelSchema: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Datadog.LLMObsLabelSchema.TypeValue
        public var description: String?
        public var hasAssessment: Bool?
        public var hasReasoning: Bool?
        public var id: String?
        public var isAssessment: Bool?
        public var isInteger: Bool?
        public var isRequired: Bool?
        public var max: Double?
        public var min: Double?
        public var values: [String]?

        public init(
            name: String,
            type: Datadog.LLMObsLabelSchema.TypeValue,
            description: String? = nil,
            hasAssessment: Bool? = nil,
            hasReasoning: Bool? = nil,
            id: String? = nil,
            isAssessment: Bool? = nil,
            isInteger: Bool? = nil,
            isRequired: Bool? = nil,
            max: Double? = nil,
            min: Double? = nil,
            values: [String]? = nil
        ) {
            self.name = name
            self.type = type
            self.description = description
            self.hasAssessment = hasAssessment
            self.hasReasoning = hasReasoning
            self.id = id
            self.isAssessment = isAssessment
            self.isInteger = isInteger
            self.isRequired = isRequired
            self.max = max
            self.min = min
            self.values = values
        }
    }
}

extension Datadog.LLMObsLabelSchema.TypeValue {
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

extension Datadog.LLMObsLabelSchema {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case score
        case categorical
        case boolean
        case text
        case other(String)
    }
}
