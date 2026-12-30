public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalsListResponseLinks: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalIncidentsUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var incidentIds: [Int64]
        public var version: Int64?

        public init(incidentIds: [Int64], version: Int64? = nil) {
            self.incidentIds = incidentIds
            self.version = version
        }
    }
}
