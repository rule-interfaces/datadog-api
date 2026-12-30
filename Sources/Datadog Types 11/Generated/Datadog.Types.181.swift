public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IOSSourcemapData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IOSSourcemapAttributes
        public var id: String
        public let type: Datadog.IOSSourcemapData.TypeValue

        public init(attributes: Datadog.IOSSourcemapAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .sourcemaps
        }

        private init(attributes: Datadog.IOSSourcemapAttributes, id: String, type: Datadog.IOSSourcemapData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IOSSourcemapData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IOSSourcemapData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sourcemaps
    }
}
