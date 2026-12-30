public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceProviderConfig: Hashable, Sendable, JSON.Coded {
        public var metricsEnabled: Bool?
        public var namespace: String?

        public init(metricsEnabled: Bool? = nil, namespace: String? = nil) {
            self.metricsEnabled = metricsEnabled
            self.namespace = namespace
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagerDutyServiceName: Hashable, Sendable, JSON.Coded {
        public var serviceName: String

        public init(serviceName: String) {
            self.serviceName = serviceName
        }
    }
}
