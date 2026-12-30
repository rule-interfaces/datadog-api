public import Coder
import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsDowntimeDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("createdBy")
        public var createdBy: String
        @Named("createdByName")
        public var createdByName: String
        public var description: String
        @Named("isEnabled")
        public var isEnabled: Bool
        public var name: String
        public var tags: [String]
        @Named("testIds")
        public var testIds: [String]
        @Named("timeSlots")
        public var timeSlots: [Datadog.SyntheticsDowntimeTimeSlotResponse]
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedBy")
        public var updatedBy: String
        @Named("updatedByName")
        public var updatedByName: String

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            createdByName: String,
            description: String,
            isEnabled: Bool,
            name: String,
            tags: [String],
            testIds: [String],
            timeSlots: [Datadog.SyntheticsDowntimeTimeSlotResponse],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedBy: String,
            updatedByName: String
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.createdByName = createdByName
            self.description = description
            self.isEnabled = isEnabled
            self.name = name
            self.tags = tags
            self.testIds = testIds
            self.timeSlots = timeSlots
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.updatedByName = updatedByName
        }
    }
}
