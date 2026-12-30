public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpScanRequestResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var jobId: String

        public init(jobId: String) {
            self.jobId = jobId
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeTypesResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var nodeTypes: [JSON]

        public init(nodeTypes: [JSON]) {
            self.nodeTypes = nodeTypes
        }
    }
}
