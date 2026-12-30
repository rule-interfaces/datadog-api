public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PowerpackTemplateVariableContents: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var values: [String]
        public var prefix: String?

        public init(name: String, values: [String], prefix: String? = nil) {
            self.name = name
            self.values = values
            self.prefix = prefix
        }
    }
}
