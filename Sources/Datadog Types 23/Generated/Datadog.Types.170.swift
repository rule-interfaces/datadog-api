public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_20
public import JSON

extension Datadog {
    public enum EntityV3: Hashable, Sendable, JSON.Coded {
        indirect case entityV3Service(Datadog.EntityV3Service)
        indirect case entityV3Datastore(Datadog.EntityV3Datastore)
        indirect case entityV3Queue(Datadog.EntityV3Queue)
        indirect case entityV3System(Datadog.EntityV3System)
        indirect case entityV3Api(Datadog.EntityV3API)
        case other(JSON)
    }
}

extension Datadog.EntityV3 {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("service") { return .entityV3Service(try Datadog.EntityV3Service.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("datastore") { return .entityV3Datastore(try Datadog.EntityV3Datastore.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("queue") { return .entityV3Queue(try Datadog.EntityV3Queue.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("system") { return .entityV3System(try Datadog.EntityV3System.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("api") { return .entityV3Api(try Datadog.EntityV3API.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .entityV3Service(let value): try Datadog.EntityV3Service.coder.json(value)
                case .entityV3Datastore(let value): try Datadog.EntityV3Datastore.coder.json(value)
                case .entityV3Queue(let value): try Datadog.EntityV3Queue.coder.json(value)
                case .entityV3System(let value): try Datadog.EntityV3System.coder.json(value)
                case .entityV3Api(let value): try Datadog.EntityV3API.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
