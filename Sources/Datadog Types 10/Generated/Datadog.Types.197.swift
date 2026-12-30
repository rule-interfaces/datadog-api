public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ELFSourcemapData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ELFSourcemapAttributes
        public var id: String
        public let type: Datadog.ELFSourcemapData.TypeValue

        public init(attributes: Datadog.ELFSourcemapAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .sourcemaps
        }

        private init(attributes: Datadog.ELFSourcemapAttributes, id: String, type: Datadog.ELFSourcemapData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ELFSourcemapData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ELFSourcemapData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sourcemaps
    }
}
