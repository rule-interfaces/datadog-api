public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyMapInlineNodeIdColumn: Hashable, Sendable, JSON.Coded {
        public let id: Datadog.TopologyMapInlineNodeIdColumn.Id
        public let kind: Datadog.TopologyMapInlineNodeIdColumn.Kind
        public var values: [String]

        public init(values: [String]) {
            self.values = values
            self.id = .id
            self.kind = .string
        }

        private init(id: Datadog.TopologyMapInlineNodeIdColumn.Id, kind: Datadog.TopologyMapInlineNodeIdColumn.Kind, values: [String]) {
            self.id = id
            self.kind = kind
            self.values = values
        }
    }
}

extension Datadog.TopologyMapInlineNodeIdColumn.Id {
    public var description: String { rawValue }
}

extension Datadog.TopologyMapInlineNodeIdColumn.Kind {
    public var description: String { rawValue }
}

extension Datadog.TopologyMapInlineNodeIdColumn {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case id
    }
}

extension Datadog.TopologyMapInlineNodeIdColumn {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}
