import Coder_Macros
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudConfigurationRuleComplianceSignalOptions: Hashable, Sendable, JSON.Coded {
        @Named("defaultActivationStatus")
        public var defaultActivationStatus: Bool?
        @Named("defaultGroupByFields")
        public var defaultGroupByFields: [String]?
        @Named("userActivationStatus")
        public var userActivationStatus: Bool?
        @Named("userGroupByFields")
        public var userGroupByFields: [String]?

        public init(defaultActivationStatus: Bool? = nil, defaultGroupByFields: [String]? = nil, userActivationStatus: Bool? = nil, userGroupByFields: [String]? = nil) {
            self.defaultActivationStatus = defaultActivationStatus
            self.defaultGroupByFields = defaultGroupByFields
            self.userActivationStatus = userActivationStatus
            self.userGroupByFields = userGroupByFields
        }
    }
}
