public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WASMSourcemapData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.WASMSourcemapAttributes
        public var id: String
        public let type: Datadog.WASMSourcemapData.TypeValue

        public init(attributes: Datadog.WASMSourcemapAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .sourcemaps
        }

        private init(attributes: Datadog.WASMSourcemapAttributes, id: String, type: Datadog.WASMSourcemapData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.WASMSourcemapData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WASMSourcemapData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sourcemaps
    }
}
