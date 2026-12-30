public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JSSourcemapData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.JSSourcemapAttributes
        public var id: String
        public let type: Datadog.JSSourcemapData.TypeValue

        public init(attributes: Datadog.JSSourcemapAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .sourcemaps
        }

        private init(attributes: Datadog.JSSourcemapAttributes, id: String, type: Datadog.JSSourcemapData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.JSSourcemapData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.JSSourcemapData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sourcemaps
    }
}
