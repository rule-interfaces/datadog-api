public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyMapInlineNodeStringColumn: Hashable, Sendable, JSON.Coded {
        public var id: Datadog.TopologyMapInlineNodeStringColumn.Id
        public let kind: Datadog.TopologyMapInlineNodeStringColumn.Kind
        public var values: [String?]

        public init(id: Datadog.TopologyMapInlineNodeStringColumn.Id, values: [String?]) {
            self.id = id
            self.values = values
            self.kind = .string
        }

        private init(id: Datadog.TopologyMapInlineNodeStringColumn.Id, kind: Datadog.TopologyMapInlineNodeStringColumn.Kind, values: [String?]) {
            self.id = id
            self.kind = kind
            self.values = values
        }
    }
}

extension Datadog.TopologyMapInlineNodeStringColumn.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "title": .title
            case "subtitle": .subtitle
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .title: "title"
        case .subtitle: "subtitle"
        case .other(let value): value
        }
    }
}

extension Datadog.TopologyMapInlineNodeStringColumn.Kind {
    public var description: String { rawValue }
}

extension Datadog.TopologyMapInlineNodeStringColumn {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case title
        case subtitle
        case other(String)
    }
}

extension Datadog.TopologyMapInlineNodeStringColumn {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}
