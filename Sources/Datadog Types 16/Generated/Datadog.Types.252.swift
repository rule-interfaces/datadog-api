import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudConfigurationRuleOptions: Hashable, Sendable, JSON.Coded {
        @Named("complianceRuleOptions")
        public var complianceRuleOptions: Datadog.CloudConfigurationComplianceRuleOptions

        public init(complianceRuleOptions: Datadog.CloudConfigurationComplianceRuleOptions) {
            self.complianceRuleOptions = complianceRuleOptions
        }
    }
}
