public import Coder
import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsSuiteSearchResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SyntheticsSuiteSearchResponseData.TypeValue.suitesSearch)
        public let type: Datadog.SyntheticsSuiteSearchResponseData.TypeValue
        public var attributes: Datadog.SyntheticsSuiteSearchResponseDataAttributes?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(attributes: Datadog.SyntheticsSuiteSearchResponseDataAttributes? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .suitesSearch
        }

        private init(type: Datadog.SyntheticsSuiteSearchResponseData.TypeValue, attributes: Datadog.SyntheticsSuiteSearchResponseDataAttributes?, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SyntheticsSuiteSearchResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsSuiteSearchResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case suitesSearch = "suites_search"
    }
}
