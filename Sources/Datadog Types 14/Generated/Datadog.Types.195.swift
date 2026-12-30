public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerGroupList: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SensitiveDataScannerGroupItem]?

        public init(data: [Datadog.SensitiveDataScannerGroupItem]? = nil) {
            self.data = data
        }
    }
}
