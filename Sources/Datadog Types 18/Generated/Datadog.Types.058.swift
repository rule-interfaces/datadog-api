public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMArchiveConfigListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RUMArchiveConfig]
        public var meta: Datadog.RUMArchiveConfigMeta

        public init(data: [Datadog.RUMArchiveConfig], meta: Datadog.RUMArchiveConfigMeta) {
            self.data = data
            self.meta = meta
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMArchiveConfigResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMArchiveConfig

        public init(data: Datadog.RUMArchiveConfig) {
            self.data = data
        }
    }
}
