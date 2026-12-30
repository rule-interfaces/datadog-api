public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestOptions: Hashable, Sendable, JSON.Coded {
        public var minFailureDuration: Int64?
        public var minLocationFailed: Int64?
        public var monitorName: String?
        public var monitorOptions: Datadog.SyntheticsTestOptionsMonitorOptions?
        public var monitorPriority: Int32?
        public var restrictedRoles: [String]?
        public var retry: Datadog.SyntheticsTestOptionsRetry?
        public var scheduling: Datadog.SyntheticsTestOptionsScheduling?
        public var tickEvery: Int64?

        public init(
            minFailureDuration: Int64? = nil,
            minLocationFailed: Int64? = nil,
            monitorName: String? = nil,
            monitorOptions: Datadog.SyntheticsTestOptionsMonitorOptions? = nil,
            monitorPriority: Int32? = nil,
            restrictedRoles: [String]? = nil,
            retry: Datadog.SyntheticsTestOptionsRetry? = nil,
            scheduling: Datadog.SyntheticsTestOptionsScheduling? = nil,
            tickEvery: Int64? = nil
        ) {
            self.minFailureDuration = minFailureDuration
            self.minLocationFailed = minLocationFailed
            self.monitorName = monitorName
            self.monitorOptions = monitorOptions
            self.monitorPriority = monitorPriority
            self.restrictedRoles = restrictedRoles
            self.retry = retry
            self.scheduling = scheduling
            self.tickEvery = tickEvery
        }
    }
}
