import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerImage: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.ContainerImage.TypeValue.containerImage)
        public let type: Datadog.ContainerImage.TypeValue
        public var attributes: Datadog.ContainerImageAttributes?
        public var id: String?

        public init(attributes: Datadog.ContainerImageAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .containerImage
        }

        private init(type: Datadog.ContainerImage.TypeValue, attributes: Datadog.ContainerImageAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ContainerImage.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ContainerImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerImage = "container_image"
    }
}
