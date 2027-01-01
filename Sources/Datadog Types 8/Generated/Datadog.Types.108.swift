public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamNotificationRuleAttributesMsTeams: Hashable, Sendable, JSON.Coded {
        public var connectorName: String?

        public init(connectorName: String? = nil) {
            self.connectorName = connectorName
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamNotificationRuleAttributesPagerduty: Hashable, Sendable, JSON.Coded {
        public var serviceName: String?

        public init(serviceName: String? = nil) {
            self.serviceName = serviceName
        }
    }
}
