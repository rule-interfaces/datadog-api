public import Coder
public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_4
public import Datadog_Types_8
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleUpdateRequestDataAttributesLayersItems: Hashable, Sendable, JSON.Coded {
        public var effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var interval: Datadog.LayerAttributesInterval
        public var members: [Datadog.ScheduleRequestDataAttributesLayersItemsMembersItems]
        public var name: String
        public var rotationStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var restrictions: [Datadog.TimeRestriction]?
        public var timeZone: String?

        public init(
            effectiveDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            interval: Datadog.LayerAttributesInterval,
            members: [Datadog.ScheduleRequestDataAttributesLayersItemsMembersItems],
            name: String,
            rotationStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            restrictions: [Datadog.TimeRestriction]? = nil,
            timeZone: String? = nil
        ) {
            self.effectiveDate = effectiveDate
            self.interval = interval
            self.members = members
            self.name = name
            self.rotationStart = rotationStart
            self.endDate = endDate
            self.id = id
            self.restrictions = restrictions
            self.timeZone = timeZone
        }
    }
}
