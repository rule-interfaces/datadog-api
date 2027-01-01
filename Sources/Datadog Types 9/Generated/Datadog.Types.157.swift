public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationErrorMeta: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var field: String?
        public var id: String?

        public init(message: String, field: String? = nil, id: String? = nil) {
            self.message = message
            self.field = field
            self.id = id
        }
    }
}
