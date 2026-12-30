public import Datadog_Types_1
public import Datadog_Types_24
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestVersionHistoryResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SyntheticsTestVersionChangeData]?
        public var meta: Datadog.SyntheticsTestVersionHistoryMeta?

        public init(data: [Datadog.SyntheticsTestVersionChangeData]? = nil, meta: Datadog.SyntheticsTestVersionHistoryMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
