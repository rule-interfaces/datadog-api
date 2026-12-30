import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormTrigger: Hashable, Sendable, JSON.Coded {
        @Named("formId")
        public var formId: String?

        public init(formId: String? = nil) {
            self.formId = formId
        }
    }
}
