public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetValidationResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var errors: [String]?
        public var valid: Bool?

        public init(errors: [String]? = nil, valid: Bool? = nil) {
            self.errors = errors
            self.valid = valid
        }
    }
}
