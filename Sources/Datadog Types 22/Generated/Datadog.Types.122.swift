public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_20
public import JSON

extension Datadog {
    public enum ContainerImageItem: Hashable, Sendable, JSON.Coded {
        indirect case containerImage(Datadog.ContainerImage)
        indirect case containerImageGroup(Datadog.ContainerImageGroup)
        case other(JSON)
    }
}

extension Datadog.ContainerImageItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("container_image") { return .containerImage(try Datadog.ContainerImage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("container_image_group") { return .containerImageGroup(try Datadog.ContainerImageGroup.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .containerImage(let value): try Datadog.ContainerImage.coder.json(value)
                case .containerImageGroup(let value): try Datadog.ContainerImageGroup.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
