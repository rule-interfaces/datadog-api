public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpScanRequestResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.McpScanRequestResponseData

        public init(data: Datadog.McpScanRequestResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeTypesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.NodeTypesResponseData

        public init(data: Datadog.NodeTypesResponseData) {
            self.data = data
        }
    }
}
