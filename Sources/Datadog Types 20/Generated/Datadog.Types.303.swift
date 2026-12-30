public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum CustomDestinationResponseForwardDestination: Hashable, Sendable, JSON.Coded {
        indirect case customDestinationResponseForwardDestinationHttp(Datadog.CustomDestinationResponseForwardDestinationHttp)
        indirect case customDestinationResponseForwardDestinationSplunk(Datadog.CustomDestinationResponseForwardDestinationSplunk)
        indirect case customDestinationResponseForwardDestinationElasticsearch(Datadog.CustomDestinationResponseForwardDestinationElasticsearch)
        indirect case customDestinationResponseForwardDestinationMicrosoftSentinel(Datadog.CustomDestinationResponseForwardDestinationMicrosoftSentinel)
        case other(JSON)
    }
}

extension Datadog.CustomDestinationResponseForwardDestination {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("microsoft_sentinel") {
                    return .customDestinationResponseForwardDestinationMicrosoftSentinel(try Datadog.CustomDestinationResponseForwardDestinationMicrosoftSentinel.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("elasticsearch") {
                    return .customDestinationResponseForwardDestinationElasticsearch(try Datadog.CustomDestinationResponseForwardDestinationElasticsearch.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("http") {
                    return .customDestinationResponseForwardDestinationHttp(try Datadog.CustomDestinationResponseForwardDestinationHttp.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("splunk_hec") {
                    return .customDestinationResponseForwardDestinationSplunk(try Datadog.CustomDestinationResponseForwardDestinationSplunk.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customDestinationResponseForwardDestinationHttp(let value): try Datadog.CustomDestinationResponseForwardDestinationHttp.coder.json(value)
                case .customDestinationResponseForwardDestinationSplunk(let value): try Datadog.CustomDestinationResponseForwardDestinationSplunk.coder.json(value)
                case .customDestinationResponseForwardDestinationElasticsearch(let value): try Datadog.CustomDestinationResponseForwardDestinationElasticsearch.coder.json(value)
                case .customDestinationResponseForwardDestinationMicrosoftSentinel(let value): try Datadog.CustomDestinationResponseForwardDestinationMicrosoftSentinel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
