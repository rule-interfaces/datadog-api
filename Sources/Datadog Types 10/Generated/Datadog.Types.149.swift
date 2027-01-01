public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttributeTypeData: Hashable, Sendable, JSON.Coded {
        public var options: [Datadog.CustomAttributeSelectOption]?

        public init(options: [Datadog.CustomAttributeSelectOption]? = nil) {
            self.options = options
        }
    }
}
