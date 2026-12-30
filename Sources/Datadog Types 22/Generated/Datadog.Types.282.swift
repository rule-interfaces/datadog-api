public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyMapInlineNodeValueColumn: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let kind: Datadog.TopologyMapInlineNodeValueColumn.Kind
        public var values: [Double?]
        public var meta: Datadog.TopologyMapInlineNodeValueColumnMeta?

        public init(id: String, values: [Double?], meta: Datadog.TopologyMapInlineNodeValueColumnMeta? = nil) {
            self.id = id
            self.values = values
            self.meta = meta
            self.kind = .scalar
        }

        private init(id: String, kind: Datadog.TopologyMapInlineNodeValueColumn.Kind, values: [Double?], meta: Datadog.TopologyMapInlineNodeValueColumnMeta?) {
            self.id = id
            self.kind = kind
            self.values = values
            self.meta = meta
        }
    }
}

extension Datadog.TopologyMapInlineNodeValueColumn.Kind {
    public var description: String { rawValue }
}

extension Datadog.TopologyMapInlineNodeValueColumn {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scalar
    }
}
