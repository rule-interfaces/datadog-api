public import Datadog_Types_1
public import Datadog_Types_17
public import JSON

extension Datadog {
    public enum WildcardWidgetRequest: Hashable, Sendable, JSON.Coded {
        indirect case treeMapWidgetRequest(Datadog.TreeMapWidgetRequest)
        indirect case timeseriesWidgetRequest(Datadog.TimeseriesWidgetRequest)
        indirect case listStreamWidgetRequest(Datadog.ListStreamWidgetRequest)
        indirect case distributionWidgetRequest(Datadog.DistributionWidgetRequest)
        case other(JSON)
    }
}

extension Datadog.WildcardWidgetRequest {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["response_format"] == .string("event_list") { return .listStreamWidgetRequest(try Datadog.ListStreamWidgetRequest.coder.parse(json: json)) }
                if json.isObject && json["response_format"] == .string("scalar") { return .treeMapWidgetRequest(try Datadog.TreeMapWidgetRequest.coder.parse(json: json)) }
                if json.isObject && json["response_format"] == .string("timeseries") { return .timeseriesWidgetRequest(try Datadog.TimeseriesWidgetRequest.coder.parse(json: json)) }
                if json.isObject { return .distributionWidgetRequest(try Datadog.DistributionWidgetRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .treeMapWidgetRequest(let value): try Datadog.TreeMapWidgetRequest.coder.json(value)
                case .timeseriesWidgetRequest(let value): try Datadog.TimeseriesWidgetRequest.coder.json(value)
                case .listStreamWidgetRequest(let value): try Datadog.ListStreamWidgetRequest.coder.json(value)
                case .distributionWidgetRequest(let value): try Datadog.DistributionWidgetRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
