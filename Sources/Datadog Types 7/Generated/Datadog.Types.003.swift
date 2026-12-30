import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleConvertResponse: Hashable, Sendable, JSON.Coded {
        @Named("ruleId")
        public var ruleId: String?
        @Named("terraformContent")
        public var terraformContent: String?

        public init(ruleId: String? = nil, terraformContent: String? = nil) {
            self.ruleId = ruleId
            self.terraformContent = terraformContent
        }
    }
}
