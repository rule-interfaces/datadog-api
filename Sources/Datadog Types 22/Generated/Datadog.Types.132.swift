public import Coder
public import Datadog_Types_1
public import Datadog_Types_19
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SavedFilterSummaryData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SavedFilterSummaryAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.SavedFilterSummaryData.TypeValue

        public init(attributes: Datadog.SavedFilterSummaryAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .savedFilters
        }

        private init(attributes: Datadog.SavedFilterSummaryAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.SavedFilterSummaryData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SavedFilterSummaryData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SavedFilterSummaryData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case savedFilters = "saved-filters"
    }
}
