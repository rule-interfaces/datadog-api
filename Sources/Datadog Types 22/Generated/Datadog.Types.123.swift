public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_20
public import JSON

extension Datadog {
    public enum ContainerItem: Hashable, Sendable, JSON.Coded {
        indirect case container(Datadog.Container)
        indirect case containerGroup(Datadog.ContainerGroup)
        case other(JSON)
    }
}

extension Datadog.ContainerItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("container") { return .container(try Datadog.Container.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("container_group") { return .containerGroup(try Datadog.ContainerGroup.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .container(let value): try Datadog.Container.coder.json(value)
                case .containerGroup(let value): try Datadog.ContainerGroup.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
