public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardTemplateVariablePresetValue: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var value: String?
        public var values: [String]?

        public init(name: String? = nil, value: String? = nil, values: [String]? = nil) {
            self.name = name
            self.value = value
            self.values = values
        }
    }
}
