public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetValidationResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.BudgetValidationResponseData.TypeValue
        public var attributes: Datadog.BudgetValidationResponseDataAttributes?
        public var id: String?

        public init(attributes: Datadog.BudgetValidationResponseDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .budgetValidation
        }

        private init(type: Datadog.BudgetValidationResponseData.TypeValue, attributes: Datadog.BudgetValidationResponseDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.BudgetValidationResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.BudgetValidationResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case budgetValidation = "budget_validation"
    }
}
