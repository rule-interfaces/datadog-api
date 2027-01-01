import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudConfigurationComplianceRuleOptions: Hashable, Sendable, JSON.Coded {
        @Named("complexRule")
        public var complexRule: Bool?
        @Named("complianceFrameworks")
        public var complianceFrameworks: [Datadog.CloudConfigurationComplianceFramework]?
        @Named("regoRule")
        public var regoRule: Datadog.CloudConfigurationRegoRule?
        @Named("resourceType")
        public var resourceType: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            complexRule: Bool? = nil,
            complianceFrameworks: [Datadog.CloudConfigurationComplianceFramework]? = nil,
            regoRule: Datadog.CloudConfigurationRegoRule? = nil,
            resourceType: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.complexRule = complexRule
            self.complianceFrameworks = complianceFrameworks
            self.regoRule = regoRule
            self.resourceType = resourceType
            self.additional = additional
        }
    }
}
