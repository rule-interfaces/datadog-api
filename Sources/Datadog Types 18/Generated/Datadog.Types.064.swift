public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationStrongLinkResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMOperationStrongLinkResponseData

        public init(data: Datadog.RUMOperationStrongLinkResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMTimeseriesAggregateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMTimeseriesAggregateResource

        public init(data: Datadog.RUMTimeseriesAggregateResource) {
            self.data = data
        }
    }
}
