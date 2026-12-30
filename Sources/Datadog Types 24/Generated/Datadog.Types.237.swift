public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_23
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCustomEvalConfigAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var evalName: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var category: String?
        public var createdBy: Datadog.LLMObsCustomEvalConfigUser?
        public var lastUpdatedBy: Datadog.LLMObsCustomEvalConfigUser?
        public var llmJudgeConfig: Datadog.LLMObsCustomEvalConfigLLMJudgeConfig?
        public var llmProvider: Datadog.LLMObsCustomEvalConfigLLMProvider?
        public var target: Datadog.LLMObsCustomEvalConfigTarget?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            evalName: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            category: String? = nil,
            createdBy: Datadog.LLMObsCustomEvalConfigUser? = nil,
            lastUpdatedBy: Datadog.LLMObsCustomEvalConfigUser? = nil,
            llmJudgeConfig: Datadog.LLMObsCustomEvalConfigLLMJudgeConfig? = nil,
            llmProvider: Datadog.LLMObsCustomEvalConfigLLMProvider? = nil,
            target: Datadog.LLMObsCustomEvalConfigTarget? = nil
        ) {
            self.createdAt = createdAt
            self.evalName = evalName
            self.updatedAt = updatedAt
            self.category = category
            self.createdBy = createdBy
            self.lastUpdatedBy = lastUpdatedBy
            self.llmJudgeConfig = llmJudgeConfig
            self.llmProvider = llmProvider
            self.target = target
        }
    }
}
