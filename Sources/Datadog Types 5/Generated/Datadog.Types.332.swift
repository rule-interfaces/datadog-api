public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberFormatUnitCustom: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var type: String?

        public init(label: String? = nil, type: String? = nil) {
            self.label = label
            self.type = type
        }
    }
}
