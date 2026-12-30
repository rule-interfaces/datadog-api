import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerGroup: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.ContainerGroup.TypeValue.containerGroup)
        public let type: Datadog.ContainerGroup.TypeValue
        public var attributes: Datadog.ContainerGroupAttributes?
        public var id: String?
        public var relationships: Datadog.ContainerGroupRelationships?

        public init(attributes: Datadog.ContainerGroupAttributes? = nil, id: String? = nil, relationships: Datadog.ContainerGroupRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .containerGroup
        }

        private init(type: Datadog.ContainerGroup.TypeValue, attributes: Datadog.ContainerGroupAttributes?, id: String?, relationships: Datadog.ContainerGroupRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.ContainerGroup.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ContainerGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerGroup = "container_group"
    }
}
