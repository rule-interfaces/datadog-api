public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagDescriptionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CostTagDescription]

        public init(data: [Datadog.CostTagDescription]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagDescriptionResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CostTagDescription

        public init(data: Datadog.CostTagDescription) {
            self.data = data
        }
    }
}
