public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationDataAttributesSource: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var sourceId: String
        public let type: Datadog.DegradationDataAttributesSource.TypeValue

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, sourceId: String) {
            self.createdAt = createdAt
            self.sourceId = sourceId
            self.type = .incident
        }

        private init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, sourceId: String, type: Datadog.DegradationDataAttributesSource.TypeValue) {
            self.createdAt = createdAt
            self.sourceId = sourceId
            self.type = type
        }
    }
}

extension Datadog.DegradationDataAttributesSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DegradationDataAttributesSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incident
    }
}
