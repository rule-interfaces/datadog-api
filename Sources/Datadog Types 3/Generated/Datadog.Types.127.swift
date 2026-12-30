public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPMetricNamespaceConfig: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool?
        public var filters: [String]?
        public var id: String?

        public init(disabled: Bool? = nil, filters: [String]? = nil, id: String? = nil) {
            self.disabled = disabled
            self.filters = filters
            self.id = id
        }
    }
}
