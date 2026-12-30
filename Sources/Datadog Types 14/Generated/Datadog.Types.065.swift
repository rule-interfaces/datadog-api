public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOCorrectionCreateData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.SLOCorrectionCreateData.TypeValue
        public var attributes: Datadog.SLOCorrectionCreateRequestAttributes?

        public init(attributes: Datadog.SLOCorrectionCreateRequestAttributes? = nil) {
            self.attributes = attributes
            self.type = .correction
        }

        private init(type: Datadog.SLOCorrectionCreateData.TypeValue, attributes: Datadog.SLOCorrectionCreateRequestAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.SLOCorrectionCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SLOCorrectionCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case correction
    }
}
