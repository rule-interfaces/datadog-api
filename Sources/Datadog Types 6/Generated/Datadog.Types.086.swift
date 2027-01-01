public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationSettingsSaml: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationSettingsSamlAutocreateUsersDomains: Hashable, Sendable, JSON.Coded {
        public var domains: [String]?
        public var enabled: Bool?

        public init(domains: [String]? = nil, enabled: Bool? = nil) {
            self.domains = domains
            self.enabled = enabled
        }
    }
}
