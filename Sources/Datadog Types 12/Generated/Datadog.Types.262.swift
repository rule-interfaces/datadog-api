public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import Datadog_Types_8
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LayerAttributes: Hashable, Sendable, JSON.Coded {
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var interval: Datadog.LayerAttributesInterval?
        public var name: String?
        public var restrictions: [Datadog.TimeRestriction]?
        public var rotationStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timeZone: String?

        public init(
            effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            interval: Datadog.LayerAttributesInterval? = nil,
            name: String? = nil,
            restrictions: [Datadog.TimeRestriction]? = nil,
            rotationStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeZone: String? = nil
        ) {
            self.effectiveDate = effectiveDate
            self.endDate = endDate
            self.interval = interval
            self.name = name
            self.restrictions = restrictions
            self.rotationStart = rotationStart
            self.timeZone = timeZone
        }
    }
}
