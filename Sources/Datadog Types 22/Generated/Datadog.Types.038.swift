public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayProviderListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiGatewayProviderResource]

        public init(data: [Datadog.AiGatewayProviderResource]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchRowsQueryResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.BatchRowsQueryResponseData?
        public var included: [Datadog.TableRowResourceData]?

        public init(data: Datadog.BatchRowsQueryResponseData? = nil, included: [Datadog.TableRowResourceData]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
