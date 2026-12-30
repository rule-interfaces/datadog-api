public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagKeysResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CostTagKey]

        public init(data: [Datadog.CostTagKey]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagKeyResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CostTagKey

        public init(data: Datadog.CostTagKey) {
            self.data = data
        }
    }
}
