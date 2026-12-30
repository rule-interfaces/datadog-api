public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCcmConfigResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var dataExportConfigs: [Datadog.DataExportConfig]?

        public init(dataExportConfigs: [Datadog.DataExportConfig]? = nil) {
            self.dataExportConfigs = dataExportConfigs
        }
    }
}
