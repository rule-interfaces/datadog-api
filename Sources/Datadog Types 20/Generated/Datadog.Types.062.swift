public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSavedFilterData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateSavedFilterAttributes
        public let type: Datadog.CreateSavedFilterData.TypeValue

        public init(attributes: Datadog.CreateSavedFilterAttributes) {
            self.attributes = attributes
            self.type = .savedFilters
        }

        private init(attributes: Datadog.CreateSavedFilterAttributes, type: Datadog.CreateSavedFilterData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CreateSavedFilterData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateSavedFilterData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case savedFilters = "saved-filters"
    }
}
