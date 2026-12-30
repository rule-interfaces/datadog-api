import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageSummaryAvailableFieldsBody: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.UsageSummaryAvailableFieldsBody.TypeValue.usageSummaryAvailableFields)
        public let type: Datadog.UsageSummaryAvailableFieldsBody.TypeValue
        public var attributes: Datadog.UsageSummaryAvailableFieldsAttributes?
        public var id: String?

        public init(attributes: Datadog.UsageSummaryAvailableFieldsAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .usageSummaryAvailableFields
        }

        private init(type: Datadog.UsageSummaryAvailableFieldsBody.TypeValue, attributes: Datadog.UsageSummaryAvailableFieldsAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.UsageSummaryAvailableFieldsBody.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UsageSummaryAvailableFieldsBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usageSummaryAvailableFields = "usage_summary_available_fields"
    }
}
