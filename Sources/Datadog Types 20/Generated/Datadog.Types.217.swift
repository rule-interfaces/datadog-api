import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudConfigurationRulePayload: Hashable, Sendable, JSON.Coded {
        public var cases: [Datadog.CloudConfigurationRuleCaseCreate]
        @Named("complianceSignalOptions")
        public var complianceSignalOptions: Datadog.CloudConfigurationRuleComplianceSignalOptions
        @Named("isEnabled")
        public var isEnabled: Bool
        public var message: String
        public var name: String
        public var options: Datadog.CloudConfigurationRuleOptions
        @Named("customMessage")
        public var customMessage: String?
        @Named("customName")
        public var customName: String?
        public var filters: [Datadog.SecurityMonitoringFilter]?
        public var tags: [String]?
        public var type: String?

        public init(
            cases: [Datadog.CloudConfigurationRuleCaseCreate],
            complianceSignalOptions: Datadog.CloudConfigurationRuleComplianceSignalOptions,
            isEnabled: Bool,
            message: String,
            name: String,
            options: Datadog.CloudConfigurationRuleOptions,
            customMessage: String? = nil,
            customName: String? = nil,
            filters: [Datadog.SecurityMonitoringFilter]? = nil,
            tags: [String]? = nil,
            type: String? = nil
        ) {
            self.cases = cases
            self.complianceSignalOptions = complianceSignalOptions
            self.isEnabled = isEnabled
            self.message = message
            self.name = name
            self.options = options
            self.customMessage = customMessage
            self.customName = customName
            self.filters = filters
            self.tags = tags
            self.type = type
        }
    }
}
