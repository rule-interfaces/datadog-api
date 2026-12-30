public import Coder
public import Datadog_Types_1
public import Datadog_Types_9
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct AiCustomRulesetResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var description: String
        public var name: String
        public var shortDescription: String
        public var rules: [Datadog.AiCustomRuleItem]?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, createdBy: String, description: String, name: String, shortDescription: String, rules: [Datadog.AiCustomRuleItem]? = nil) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.name = name
            self.shortDescription = shortDescription
            self.rules = rules
        }
    }
}
