public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortablePdbSourcemapData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PortablePdbSourcemapAttributes
        public var id: String
        public let type: Datadog.PortablePdbSourcemapData.TypeValue

        public init(attributes: Datadog.PortablePdbSourcemapAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .sourcemaps
        }

        private init(attributes: Datadog.PortablePdbSourcemapAttributes, id: String, type: Datadog.PortablePdbSourcemapData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.PortablePdbSourcemapData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PortablePdbSourcemapData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sourcemaps
    }
}
