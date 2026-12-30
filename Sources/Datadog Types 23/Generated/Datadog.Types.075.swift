public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagConfigurationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricTagConfiguration?

        public init(data: Datadog.MetricTagConfiguration? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorNotificationRuleListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MonitorNotificationRuleData]?
        public var included: [Datadog.User]?

        public init(data: [Datadog.MonitorNotificationRuleData]? = nil, included: [Datadog.User]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
