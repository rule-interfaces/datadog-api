public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenancyConfigList: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TenancyConfigData]

        public init(data: [Datadog.TenancyConfigData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenancyConfig: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TenancyConfigData?

        public init(data: Datadog.TenancyConfigData? = nil) {
            self.data = data
        }
    }
}
