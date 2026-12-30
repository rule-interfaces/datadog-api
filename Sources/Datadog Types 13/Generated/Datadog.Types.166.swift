public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReactNativeSourcemapData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ReactNativeSourcemapAttributes
        public var id: String
        public let type: Datadog.ReactNativeSourcemapData.TypeValue

        public init(attributes: Datadog.ReactNativeSourcemapAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .sourcemaps
        }

        private init(attributes: Datadog.ReactNativeSourcemapAttributes, id: String, type: Datadog.ReactNativeSourcemapData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ReactNativeSourcemapData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ReactNativeSourcemapData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sourcemaps
    }
}
