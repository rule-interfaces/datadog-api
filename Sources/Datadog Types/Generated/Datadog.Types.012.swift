public import Datadog_Types_1
public import Datadog_Types_24
public import JSON

extension Datadog {
    public enum CIAppCreatePipelineEventRequestDataSingleOrArray: Hashable, Sendable, JSON.Coded {
        indirect case ciAppCreatePipelineEventRequestData(Datadog.CIAppCreatePipelineEventRequestData)
        indirect case list([Datadog.CIAppCreatePipelineEventRequestData])
        case other(JSON)
    }
}

extension Datadog.CIAppCreatePipelineEventRequestDataSingleOrArray {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("cipipeline_resource_request") {
                    return .ciAppCreatePipelineEventRequestData(try Datadog.CIAppCreatePipelineEventRequestData.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Datadog.CIAppCreatePipelineEventRequestData.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ciAppCreatePipelineEventRequestData(let value): try Datadog.CIAppCreatePipelineEventRequestData.coder.json(value)
                case .list(let value): try JSON.Array(Datadog.CIAppCreatePipelineEventRequestData.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
