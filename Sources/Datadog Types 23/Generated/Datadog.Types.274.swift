public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCustomEvalConfigLLMJudgeConfig: Hashable, Sendable, JSON.Coded {
        public var inferenceParams: Datadog.LLMObsCustomEvalConfigInferenceParams
        public var assessmentCriteria: Datadog.LLMObsCustomEvalConfigAssessmentCriteria?
        public var contextQuery: String?
        public var lastUsedLibraryPromptTemplateName: String?
        public var modifiedLibraryPromptTemplate: Bool?
        public var outputSchema: JSON?
        public var parsingType: Datadog.LLMObsCustomEvalConfigLLMJudgeConfig.ParsingType?
        public var promptTemplate: [Datadog.LLMObsCustomEvalConfigPromptMessage]?
        public var targetQuery: String?
        public var userSpecifiedJsonPostProcessingFunction: String?

        public init(
            inferenceParams: Datadog.LLMObsCustomEvalConfigInferenceParams,
            assessmentCriteria: Datadog.LLMObsCustomEvalConfigAssessmentCriteria? = nil,
            contextQuery: String? = nil,
            lastUsedLibraryPromptTemplateName: String? = nil,
            modifiedLibraryPromptTemplate: Bool? = nil,
            outputSchema: JSON? = nil,
            parsingType: Datadog.LLMObsCustomEvalConfigLLMJudgeConfig.ParsingType? = nil,
            promptTemplate: [Datadog.LLMObsCustomEvalConfigPromptMessage]? = nil,
            targetQuery: String? = nil,
            userSpecifiedJsonPostProcessingFunction: String? = nil
        ) {
            self.inferenceParams = inferenceParams
            self.assessmentCriteria = assessmentCriteria
            self.contextQuery = contextQuery
            self.lastUsedLibraryPromptTemplateName = lastUsedLibraryPromptTemplateName
            self.modifiedLibraryPromptTemplate = modifiedLibraryPromptTemplate
            self.outputSchema = outputSchema
            self.parsingType = parsingType
            self.promptTemplate = promptTemplate
            self.targetQuery = targetQuery
            self.userSpecifiedJsonPostProcessingFunction = userSpecifiedJsonPostProcessingFunction
        }
    }
}

extension Datadog.LLMObsCustomEvalConfigLLMJudgeConfig.ParsingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "structured_output": .structuredOutput
            case "json": .json
            case "keyword_search": .keywordSearch
            case "typed_questions": .typedQuestions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .structuredOutput: "structured_output"
        case .json: "json"
        case .keywordSearch: "keyword_search"
        case .typedQuestions: "typed_questions"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsCustomEvalConfigLLMJudgeConfig {
    public enum ParsingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case structuredOutput
        case json
        case keywordSearch
        case typedQuestions
        case other(String)
    }
}
