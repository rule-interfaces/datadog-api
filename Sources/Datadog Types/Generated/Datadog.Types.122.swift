import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsFastTestResultData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SyntheticsFastTestResultData.TypeValue.result)
        public let type: Datadog.SyntheticsFastTestResultData.TypeValue
        public var attributes: Datadog.SyntheticsFastTestResultAttributes?
        public var id: String?

        @inline(never)
        public init(attributes: Datadog.SyntheticsFastTestResultAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .result
        }

        private init(type: Datadog.SyntheticsFastTestResultData.TypeValue, attributes: Datadog.SyntheticsFastTestResultAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SyntheticsFastTestResultData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsFastTestResultData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case result
    }
}
