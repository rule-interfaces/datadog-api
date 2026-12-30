public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchSubjectTypeV2RequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsPatchSubjectTypeV2RequestDataAttributes
        public let type: Datadog.ExperimentsPatchSubjectTypeV2RequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.ExperimentsPatchSubjectTypeV2RequestDataAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .subjectTypes
        }

        private init(attributes: Datadog.ExperimentsPatchSubjectTypeV2RequestDataAttributes, type: Datadog.ExperimentsPatchSubjectTypeV2RequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.ExperimentsPatchSubjectTypeV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsPatchSubjectTypeV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subjectTypes = "subject-types"
    }
}
