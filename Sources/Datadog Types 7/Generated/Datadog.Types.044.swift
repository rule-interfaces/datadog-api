public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringIntegrationActivateAttributes: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        public var name: String?
        public var settings: JSON?

        public init(domain: String? = nil, name: String? = nil, settings: JSON? = nil) {
            self.domain = domain
            self.name = name
            self.settings = settings
        }
    }
}
