import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerImageGroup: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.ContainerImageGroup.TypeValue.containerImageGroup)
        public let type: Datadog.ContainerImageGroup.TypeValue
        public var attributes: Datadog.ContainerImageGroupAttributes?
        public var id: String?
        public var relationships: Datadog.ContainerImageGroupRelationships?

        public init(attributes: Datadog.ContainerImageGroupAttributes? = nil, id: String? = nil, relationships: Datadog.ContainerImageGroupRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .containerImageGroup
        }

        private init(type: Datadog.ContainerImageGroup.TypeValue, attributes: Datadog.ContainerImageGroupAttributes?, id: String?, relationships: Datadog.ContainerImageGroupRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.ContainerImageGroup.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ContainerImageGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerImageGroup = "container_image_group"
    }
}
