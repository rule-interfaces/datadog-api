public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct ExperimentsPatchExperimentV2ResponseDataAttributesWarehouseExposureConfiguration: Hashable, Sendable, JSON.Coded {
        public var exposureSqlModelId: String
        public var entryPoint: Datadog.ExperimentsWarehouseEntryPoint?
        public var experimentKey: String?

        public init(exposureSqlModelId: String, entryPoint: Datadog.ExperimentsWarehouseEntryPoint? = nil, experimentKey: String? = nil) {
            self.exposureSqlModelId = exposureSqlModelId
            self.entryPoint = entryPoint
            self.experimentKey = experimentKey
        }
    }
}
