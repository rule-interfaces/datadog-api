public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImportFieldAttributesMultipleValue: Hashable, Sendable, JSON.Coded {
        public var value: [String]?

        public init(value: [String]? = nil) {
            self.value = value
        }
    }
}
