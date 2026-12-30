public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerGroupData: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SensitiveDataScannerGroup?

        public init(data: Datadog.SensitiveDataScannerGroup? = nil) {
            self.data = data
        }
    }
}
