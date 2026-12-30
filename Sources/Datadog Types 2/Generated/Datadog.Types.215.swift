public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeMonitorIdentifierId: Hashable, Sendable, JSON.Coded {
        public var monitorId: Int64
        @Rest
        public var additional: [String: JSON]

        public init(monitorId: Int64, additional: [String: JSON] = [:]) {
            self.monitorId = monitorId
            self.additional = additional
        }
    }
}
