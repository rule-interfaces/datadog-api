public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDevicesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DevicesListData]?
        public var meta: Datadog.ListDevicesResponseMetadata?

        public init(data: [Datadog.DevicesListData]? = nil, meta: Datadog.ListDevicesResponseMetadata? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
