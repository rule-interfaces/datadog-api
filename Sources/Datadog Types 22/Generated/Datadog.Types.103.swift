public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFlakyTestsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateFlakyTestsResponseData?

        public init(data: Datadog.UpdateFlakyTestsResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TraceResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TraceData

        public init(data: Datadog.TraceData) {
            self.data = data
        }
    }
}
