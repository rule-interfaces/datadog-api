public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORAFailureFetchResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DORAIncidentObject?

        public init(data: Datadog.DORAIncidentObject? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceBaseArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DeviceBaseData]
        public var links: Datadog.DeviceBaseArrayLinks?
        public var meta: Datadog.DeviceBaseArrayMeta?

        public init(data: [Datadog.DeviceBaseData], links: Datadog.DeviceBaseArrayLinks? = nil, meta: Datadog.DeviceBaseArrayMeta? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
