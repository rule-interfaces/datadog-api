public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.DowntimeMetaPage?

        public init(page: Datadog.DowntimeMetaPage? = nil) {
            self.page = page
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceBaseArrayMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.DeviceBaseArrayMetaPage?

        public init(page: Datadog.DeviceBaseArrayMetaPage? = nil) {
            self.page = page
        }
    }
}
