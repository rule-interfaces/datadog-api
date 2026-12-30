public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMetricV2DTO: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsMetricV2DTOData

        @inline(never)
        public init(data: Datadog.ExperimentsMetricV2DTOData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPublicProtocolResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsPublicProtocolResponseData

        @inline(never)
        public init(data: Datadog.ExperimentsPublicProtocolResponseData) {
            self.data = data
        }
    }
}
