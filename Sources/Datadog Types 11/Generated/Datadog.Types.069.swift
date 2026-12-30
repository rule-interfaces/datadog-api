public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsSubjectTypeV2DTOData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsSubjectTypeV2DTOData.TypeValue
        public var attributes: Datadog.ExperimentsSubjectTypeV2DTODataAttributes?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.ExperimentsSubjectTypeV2DTODataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .subjectTypes
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ExperimentsSubjectTypeV2DTOData.TypeValue, attributes: Datadog.ExperimentsSubjectTypeV2DTODataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsSubjectTypeV2DTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsSubjectTypeV2DTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subjectTypes = "subject-types"
    }
}
