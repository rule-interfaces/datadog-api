public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateSubjectTypeV2RequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsCreateSubjectTypeV2RequestDataAttributes
        public let type: Datadog.ExperimentsCreateSubjectTypeV2RequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.ExperimentsCreateSubjectTypeV2RequestDataAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .subjectTypes
        }

        private init(attributes: Datadog.ExperimentsCreateSubjectTypeV2RequestDataAttributes, type: Datadog.ExperimentsCreateSubjectTypeV2RequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.ExperimentsCreateSubjectTypeV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsCreateSubjectTypeV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subjectTypes = "subject-types"
    }
}
