public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GpuBenchmarkData

        @inline(never)
        public init(data: Datadog.GpuBenchmarkData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentGoogleChatConfigurationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentGoogleChatConfigurationDataResponse
        public var included: [Datadog.IncidentUserData]?

        public init(data: Datadog.IncidentGoogleChatConfigurationDataResponse, included: [Datadog.IncidentUserData]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
