import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOCorrectionUpdateData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SLOCorrectionUpdateData.TypeValue.correction)
        public let type: Datadog.SLOCorrectionUpdateData.TypeValue
        public var attributes: Datadog.SLOCorrectionUpdateRequestAttributes?

        public init(attributes: Datadog.SLOCorrectionUpdateRequestAttributes? = nil) {
            self.attributes = attributes
            self.type = .correction
        }

        private init(type: Datadog.SLOCorrectionUpdateData.TypeValue, attributes: Datadog.SLOCorrectionUpdateRequestAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.SLOCorrectionUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SLOCorrectionUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case correction
    }
}
