public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IL2CPPSourcemapData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IL2CPPSourcemapAttributes
        public var id: String
        public let type: Datadog.IL2CPPSourcemapData.TypeValue

        public init(attributes: Datadog.IL2CPPSourcemapAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .sourcemaps
        }

        private init(attributes: Datadog.IL2CPPSourcemapAttributes, id: String, type: Datadog.IL2CPPSourcemapData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IL2CPPSourcemapData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IL2CPPSourcemapData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sourcemaps
    }
}
