public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_23
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCustomEvalConfigUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var target: Datadog.LLMObsCustomEvalConfigTarget
        public var category: String?
        public var evalName: String?
        public var llmJudgeConfig: Datadog.LLMObsCustomEvalConfigLLMJudgeConfig?
        public var llmProvider: Datadog.LLMObsCustomEvalConfigLLMProvider?

        public init(
            target: Datadog.LLMObsCustomEvalConfigTarget,
            category: String? = nil,
            evalName: String? = nil,
            llmJudgeConfig: Datadog.LLMObsCustomEvalConfigLLMJudgeConfig? = nil,
            llmProvider: Datadog.LLMObsCustomEvalConfigLLMProvider? = nil
        ) {
            self.target = target
            self.category = category
            self.evalName = evalName
            self.llmJudgeConfig = llmJudgeConfig
            self.llmProvider = llmProvider
        }
    }
}
