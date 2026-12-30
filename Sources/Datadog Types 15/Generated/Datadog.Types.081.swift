public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountFilters: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AccountFiltersAttributes
        public let type: Datadog.AccountFilters.TypeValue
        public var id: String?

        public init(attributes: Datadog.AccountFiltersAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .accountFilters
        }

        private init(attributes: Datadog.AccountFiltersAttributes, type: Datadog.AccountFilters.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.AccountFilters.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AccountFilters {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountFilters = "account_filters"
    }
}
