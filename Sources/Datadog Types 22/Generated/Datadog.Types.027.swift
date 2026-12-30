public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelemetryQuotasResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TelemetryQuotaData]

        public init(data: [Datadog.TelemetryQuotaData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelemetryQuotaResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TelemetryQuotaData

        public init(data: Datadog.TelemetryQuotaData) {
            self.data = data
        }
    }
}
