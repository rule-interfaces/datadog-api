public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafCustomRuleListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ApplicationSecurityWafCustomRuleData]?

        public init(data: [Datadog.ApplicationSecurityWafCustomRuleData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafCustomRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ApplicationSecurityWafCustomRuleData?

        public init(data: Datadog.ApplicationSecurityWafCustomRuleData? = nil) {
            self.data = data
        }
    }
}
