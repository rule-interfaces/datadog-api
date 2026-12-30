public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct ExperimentsCreateExperimentV2RequestDataAttributesWarehouseExposureConfiguration: Hashable, Sendable, JSON.Coded {
        public var experimentKey: String
        public var exposureSqlModelId: String
        public var entryPoint: Datadog.ExperimentsWarehouseEntryPoint?

        public init(experimentKey: String, exposureSqlModelId: String, entryPoint: Datadog.ExperimentsWarehouseEntryPoint? = nil) {
            self.experimentKey = experimentKey
            self.exposureSqlModelId = exposureSqlModelId
            self.entryPoint = entryPoint
        }
    }
}
