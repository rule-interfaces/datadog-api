import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuiteJsonPatchRequestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SuiteJsonPatchRequestData.TypeValue.suitesJsonPatch)
        public let type: Datadog.SuiteJsonPatchRequestData.TypeValue
        public var attributes: Datadog.SuiteJsonPatchRequestDataAttributes?

        public init(attributes: Datadog.SuiteJsonPatchRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .suitesJsonPatch
        }

        private init(type: Datadog.SuiteJsonPatchRequestData.TypeValue, attributes: Datadog.SuiteJsonPatchRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.SuiteJsonPatchRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SuiteJsonPatchRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case suitesJsonPatch = "suites_json_patch"
    }
}
