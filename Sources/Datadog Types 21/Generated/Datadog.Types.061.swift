public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricVolumesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricVolumes?

        public init(data: Datadog.MetricVolumes? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabFacetValuesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ModelLabFacetValuesData

        public init(data: Datadog.ModelLabFacetValuesData) {
            self.data = data
        }
    }
}
