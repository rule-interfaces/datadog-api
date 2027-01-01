public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsWarehouseEntryPoint: Hashable, Sendable, JSON.Coded {
        public var filters: [Datadog.ExperimentsWarehouseExposureFilter]
        public var measureId: String

        public init(filters: [Datadog.ExperimentsWarehouseExposureFilter], measureId: String) {
            self.filters = filters
            self.measureId = measureId
        }
    }
}
