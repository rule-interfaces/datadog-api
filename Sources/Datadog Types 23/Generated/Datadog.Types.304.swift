public import Datadog_Types_1
public import Datadog_Types_22
public import JSON

extension Datadog {
    public enum SankeyWidgetRequest: Hashable, Sendable, JSON.Coded {
        indirect case sankeyRumRequest(Datadog.SankeyRumRequest)
        indirect case sankeyNetworkRequest(Datadog.SankeyNetworkRequest)
        case other(JSON)
    }
}

extension Datadog.SankeyWidgetRequest {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["request_type"] == .string("sankey") { return .sankeyRumRequest(try Datadog.SankeyRumRequest.coder.parse(json: json)) }
                if json.isObject && json["request_type"] == .string("netflow_sankey") { return .sankeyNetworkRequest(try Datadog.SankeyNetworkRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sankeyRumRequest(let value): try Datadog.SankeyRumRequest.coder.json(value)
                case .sankeyNetworkRequest(let value): try Datadog.SankeyNetworkRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
