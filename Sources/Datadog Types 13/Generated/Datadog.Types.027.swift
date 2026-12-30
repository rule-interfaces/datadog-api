public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMExclusionFilterCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMExclusionFilterCreateAttributes
        public let type: Datadog.RUMExclusionFilterCreateData.TypeValue

        public init(attributes: Datadog.RUMExclusionFilterCreateAttributes) {
            self.attributes = attributes
            self.type = .exclusionFilters
        }

        private init(attributes: Datadog.RUMExclusionFilterCreateAttributes, type: Datadog.RUMExclusionFilterCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.RUMExclusionFilterCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMExclusionFilterCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exclusionFilters = "exclusion_filters"
    }
}
