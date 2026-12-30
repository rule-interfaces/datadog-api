public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionFilterSuggestion: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMRetentionFilterSuggestionAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.RUMRetentionFilterSuggestion.TypeValue

        public init(attributes: Datadog.RUMRetentionFilterSuggestionAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .retentionFilterSuggestions
        }

        private init(attributes: Datadog.RUMRetentionFilterSuggestionAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.RUMRetentionFilterSuggestion.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMRetentionFilterSuggestion.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMRetentionFilterSuggestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionFilterSuggestions = "retention_filter_suggestions"
    }
}
