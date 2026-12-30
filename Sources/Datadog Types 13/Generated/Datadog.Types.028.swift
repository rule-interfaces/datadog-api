public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMExclusionFilterUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMExclusionFilterUpdateAttributes
        public var id: String
        public let type: Datadog.RUMExclusionFilterUpdateData.TypeValue

        public init(attributes: Datadog.RUMExclusionFilterUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .exclusionFilters
        }

        private init(attributes: Datadog.RUMExclusionFilterUpdateAttributes, id: String, type: Datadog.RUMExclusionFilterUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMExclusionFilterUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMExclusionFilterUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exclusionFilters = "exclusion_filters"
    }
}
