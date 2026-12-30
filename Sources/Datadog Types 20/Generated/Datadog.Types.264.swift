public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum CustomDestinationForwardDestination: Hashable, Sendable, JSON.Coded {
        indirect case customDestinationForwardDestinationHttp(Datadog.CustomDestinationForwardDestinationHttp)
        indirect case customDestinationForwardDestinationSplunk(Datadog.CustomDestinationForwardDestinationSplunk)
        indirect case customDestinationForwardDestinationElasticsearch(Datadog.CustomDestinationForwardDestinationElasticsearch)
        indirect case customDestinationForwardDestinationMicrosoftSentinel(Datadog.CustomDestinationForwardDestinationMicrosoftSentinel)
        case other(JSON)
    }
}

extension Datadog.CustomDestinationForwardDestination {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("microsoft_sentinel") {
                    return .customDestinationForwardDestinationMicrosoftSentinel(try Datadog.CustomDestinationForwardDestinationMicrosoftSentinel.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("elasticsearch") {
                    return .customDestinationForwardDestinationElasticsearch(try Datadog.CustomDestinationForwardDestinationElasticsearch.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("http") { return .customDestinationForwardDestinationHttp(try Datadog.CustomDestinationForwardDestinationHttp.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("splunk_hec") {
                    return .customDestinationForwardDestinationSplunk(try Datadog.CustomDestinationForwardDestinationSplunk.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customDestinationForwardDestinationHttp(let value): try Datadog.CustomDestinationForwardDestinationHttp.coder.json(value)
                case .customDestinationForwardDestinationSplunk(let value): try Datadog.CustomDestinationForwardDestinationSplunk.coder.json(value)
                case .customDestinationForwardDestinationElasticsearch(let value): try Datadog.CustomDestinationForwardDestinationElasticsearch.coder.json(value)
                case .customDestinationForwardDestinationMicrosoftSentinel(let value): try Datadog.CustomDestinationForwardDestinationMicrosoftSentinel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
