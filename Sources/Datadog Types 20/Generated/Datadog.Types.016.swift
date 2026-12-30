public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsCURConfigsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AwsCURConfig]

        public init(data: [Datadog.AwsCURConfig]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsCurConfigResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AwsCurConfigResponseData?

        public init(data: Datadog.AwsCurConfigResponseData? = nil) {
            self.data = data
        }
    }
}
