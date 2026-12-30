public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchSavedFilterData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PatchSavedFilterAttributes
        public let type: Datadog.PatchSavedFilterData.TypeValue

        public init(attributes: Datadog.PatchSavedFilterAttributes) {
            self.attributes = attributes
            self.type = .savedFilters
        }

        private init(attributes: Datadog.PatchSavedFilterAttributes, type: Datadog.PatchSavedFilterData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.PatchSavedFilterData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PatchSavedFilterData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case savedFilters = "saved-filters"
    }
}
