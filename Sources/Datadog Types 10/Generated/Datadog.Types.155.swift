import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Container: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.Container.TypeValue.container)
        public let type: Datadog.Container.TypeValue
        public var attributes: Datadog.ContainerAttributes?
        public var id: String?

        public init(attributes: Datadog.ContainerAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .container
        }

        private init(type: Datadog.Container.TypeValue, attributes: Datadog.ContainerAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.Container.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Container {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case container
    }
}
