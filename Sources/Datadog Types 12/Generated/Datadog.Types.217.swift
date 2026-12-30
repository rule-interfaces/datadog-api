public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NDKSourcemapData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.NDKSourcemapAttributes
        public var id: String
        public let type: Datadog.NDKSourcemapData.TypeValue

        public init(attributes: Datadog.NDKSourcemapAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .sourcemaps
        }

        private init(attributes: Datadog.NDKSourcemapAttributes, id: String, type: Datadog.NDKSourcemapData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.NDKSourcemapData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NDKSourcemapData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sourcemaps
    }
}
