public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudConfigurationComplianceFramework: Hashable, Sendable, JSON.Coded {
        public var control: String?
        public var framework: String?
        public var isDefault: Bool?
        public var message: String?
        public var requirement: String?
        public var version: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            control: String? = nil,
            framework: String? = nil,
            isDefault: Bool? = nil,
            message: String? = nil,
            requirement: String? = nil,
            version: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.control = control
            self.framework = framework
            self.isDefault = isDefault
            self.message = message
            self.requirement = requirement
            self.version = version
            self.additional = additional
        }
    }
}
