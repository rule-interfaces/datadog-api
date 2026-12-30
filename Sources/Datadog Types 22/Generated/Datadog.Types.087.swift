public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerStandardPatternsResponseData: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SensitiveDataScannerStandardPatternsResponseItem]?

        public init(data: [Datadog.SensitiveDataScannerStandardPatternsResponseItem]? = nil) {
            self.data = data
        }
    }
}
