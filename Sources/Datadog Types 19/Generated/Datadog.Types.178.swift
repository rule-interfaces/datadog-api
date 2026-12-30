import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOCorrection: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SLOCorrection.TypeValue.correction)
        public let type: Datadog.SLOCorrection.TypeValue
        public var attributes: Datadog.SLOCorrectionResponseAttributes?
        public var id: String?

        public init(attributes: Datadog.SLOCorrectionResponseAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .correction
        }

        private init(type: Datadog.SLOCorrection.TypeValue, attributes: Datadog.SLOCorrectionResponseAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SLOCorrection.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SLOCorrection {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case correction
    }
}
