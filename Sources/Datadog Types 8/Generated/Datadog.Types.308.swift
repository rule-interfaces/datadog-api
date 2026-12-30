public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyMapInlineEdgeColumn: Hashable, Sendable, JSON.Coded {
        public var id: Datadog.TopologyMapInlineEdgeColumn.Id
        public let kind: Datadog.TopologyMapInlineEdgeColumn.Kind
        public var values: [String]

        public init(id: Datadog.TopologyMapInlineEdgeColumn.Id, values: [String]) {
            self.id = id
            self.values = values
            self.kind = .string
        }

        private init(id: Datadog.TopologyMapInlineEdgeColumn.Id, kind: Datadog.TopologyMapInlineEdgeColumn.Kind, values: [String]) {
            self.id = id
            self.kind = kind
            self.values = values
        }
    }
}

extension Datadog.TopologyMapInlineEdgeColumn.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "source": .source
            case "target": .target
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .source: "source"
        case .target: "target"
        case .other(let value): value
        }
    }
}

extension Datadog.TopologyMapInlineEdgeColumn.Kind {
    public var description: String { rawValue }
}

extension Datadog.TopologyMapInlineEdgeColumn {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case source
        case target
        case other(String)
    }
}

extension Datadog.TopologyMapInlineEdgeColumn {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}
