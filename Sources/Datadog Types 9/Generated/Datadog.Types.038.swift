public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiCustomRulesetRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiCustomRulesetRequestAttributes?
        public var id: String?
        public var type: String?

        public init(attributes: Datadog.AiCustomRulesetRequestAttributes? = nil, id: String? = nil, type: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}
