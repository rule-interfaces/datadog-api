public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemApiPayload: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ItemApiPayloadData?

        public init(data: Datadog.ItemApiPayloadData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GcpScanOptionsArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.GcpScanOptionsData]

        public init(data: [Datadog.GcpScanOptionsData]) {
            self.data = data
        }
    }
}
