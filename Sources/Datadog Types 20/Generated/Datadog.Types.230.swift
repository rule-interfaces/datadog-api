public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComponentGrid: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var properties: Datadog.ComponentGridProperties
        public let type: Datadog.ComponentGrid.TypeValue
        public var events: [Datadog.AppBuilderEvent]?
        public var id: String?

        public init(name: String, properties: Datadog.ComponentGridProperties, events: [Datadog.AppBuilderEvent]? = nil, id: String? = nil) {
            self.name = name
            self.properties = properties
            self.events = events
            self.id = id
            self.type = .grid
        }

        private init(name: String, properties: Datadog.ComponentGridProperties, type: Datadog.ComponentGrid.TypeValue, events: [Datadog.AppBuilderEvent]?, id: String?) {
            self.name = name
            self.properties = properties
            self.type = type
            self.events = events
            self.id = id
        }
    }
}

extension Datadog.ComponentGrid.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ComponentGrid {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case grid
    }
}
