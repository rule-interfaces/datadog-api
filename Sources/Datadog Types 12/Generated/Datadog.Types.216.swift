public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JVMSourcemapData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.JVMSourcemapAttributes
        public var id: String
        public let type: Datadog.JVMSourcemapData.TypeValue

        public init(attributes: Datadog.JVMSourcemapAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .sourcemaps
        }

        private init(attributes: Datadog.JVMSourcemapAttributes, id: String, type: Datadog.JVMSourcemapData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.JVMSourcemapData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.JVMSourcemapData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sourcemaps
    }
}
