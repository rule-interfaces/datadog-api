public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct STIXObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var confidence: Int32?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var externalReferences: [JSON]?
        public var indicatorTypes: [String]?
        public var killChainPhases: [JSON]?
        public var labels: [String]?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var objectMarkingRefs: [String]?
        public var pattern: String?
        public var patternType: String?
        public var revoked: Bool?
        public var specVersion: String?
        public var validFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String,
            type: String,
            confidence: Int32? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            externalReferences: [JSON]? = nil,
            indicatorTypes: [String]? = nil,
            killChainPhases: [JSON]? = nil,
            labels: [String]? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            objectMarkingRefs: [String]? = nil,
            pattern: String? = nil,
            patternType: String? = nil,
            revoked: Bool? = nil,
            specVersion: String? = nil,
            validFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.type = type
            self.confidence = confidence
            self.created = created
            self.externalReferences = externalReferences
            self.indicatorTypes = indicatorTypes
            self.killChainPhases = killChainPhases
            self.labels = labels
            self.modified = modified
            self.objectMarkingRefs = objectMarkingRefs
            self.pattern = pattern
            self.patternType = patternType
            self.revoked = revoked
            self.specVersion = specVersion
            self.validFrom = validFrom
            self.validUntil = validUntil
            self.additional = additional
        }
    }
}
