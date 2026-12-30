import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttributeSelectOption: Hashable, Sendable, JSON.Coded {
        public var value: String

        public init(value: String) {
            self.value = value
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityResponseIncludedRawSchemaAttributes: Hashable, Sendable, JSON.Coded {
        @Named("rawSchema")
        public var rawSchema: String?

        public init(rawSchema: String? = nil) {
            self.rawSchema = rawSchema
        }
    }
}
