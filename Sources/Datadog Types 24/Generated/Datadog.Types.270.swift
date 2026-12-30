public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_8
public import JSON

extension Datadog {
    public enum TopologyMapInlineNodeColumn: Hashable, Sendable, JSON.Coded {
        indirect case topologyMapInlineNodeIdColumn(Datadog.TopologyMapInlineNodeIdColumn)
        indirect case topologyMapInlineNodeStringColumn(Datadog.TopologyMapInlineNodeStringColumn)
        indirect case topologyMapInlineNodeValueColumn(Datadog.TopologyMapInlineNodeValueColumn)
        case other(JSON)
    }
}

extension Datadog.TopologyMapInlineNodeColumn {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["id"] == .string("id") && json["kind"] == .string("string") {
                    return .topologyMapInlineNodeIdColumn(try Datadog.TopologyMapInlineNodeIdColumn.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("string") { return .topologyMapInlineNodeStringColumn(try Datadog.TopologyMapInlineNodeStringColumn.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("scalar") { return .topologyMapInlineNodeValueColumn(try Datadog.TopologyMapInlineNodeValueColumn.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .topologyMapInlineNodeIdColumn(let value): try Datadog.TopologyMapInlineNodeIdColumn.coder.json(value)
                case .topologyMapInlineNodeStringColumn(let value): try Datadog.TopologyMapInlineNodeStringColumn.coder.json(value)
                case .topologyMapInlineNodeValueColumn(let value): try Datadog.TopologyMapInlineNodeValueColumn.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
