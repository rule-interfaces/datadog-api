public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorConfigPolicyListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MonitorConfigPolicyResponseData]?

        public init(data: [Datadog.MonitorConfigPolicyResponseData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorConfigPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MonitorConfigPolicyResponseData?

        public init(data: Datadog.MonitorConfigPolicyResponseData? = nil) {
            self.data = data
        }
    }
}
