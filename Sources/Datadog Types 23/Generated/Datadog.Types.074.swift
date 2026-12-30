public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_20
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DerivedMetricResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DerivedMetricData

        public init(data: Datadog.DerivedMetricData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAssetsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricAssetResponseData?
        public var included: [Datadog.MetricAssetResponseIncluded]?

        public init(data: Datadog.MetricAssetResponseData? = nil, included: [Datadog.MetricAssetResponseIncluded]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
