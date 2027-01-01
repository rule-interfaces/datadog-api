import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesValidateQueryResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        @Named("Canonical")
        public var canonical: String

        public init(canonical: String) {
            self.canonical = canonical
        }
    }
}
