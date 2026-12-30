public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureScanOptionsArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AzureScanOptionsData]

        public init(data: [Datadog.AzureScanOptionsData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureScanOptions: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AzureScanOptionsData?

        public init(data: Datadog.AzureScanOptionsData? = nil) {
            self.data = data
        }
    }
}
