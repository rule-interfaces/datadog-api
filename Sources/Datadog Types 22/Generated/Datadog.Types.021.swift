public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnitCostResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UnitCostDataResponse

        public init(data: Datadog.UnitCostDataResponse) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureEmbedCreateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecureEmbedCreateResponseData

        public init(data: Datadog.SecureEmbedCreateResponseData) {
            self.data = data
        }
    }
}
