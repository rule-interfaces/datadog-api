import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsDowntimeDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        @Named("isEnabled")
        public var isEnabled: Bool
        public var name: String
        @Named("testIds")
        public var testIds: [String]
        @Named("timeSlots")
        public var timeSlots: [Datadog.SyntheticsDowntimeTimeSlotRequest]
        public var description: String?
        public var tags: [String]?

        public init(isEnabled: Bool, name: String, testIds: [String], timeSlots: [Datadog.SyntheticsDowntimeTimeSlotRequest], description: String? = nil, tags: [String]? = nil) {
            self.isEnabled = isEnabled
            self.name = name
            self.testIds = testIds
            self.timeSlots = timeSlots
            self.description = description
            self.tags = tags
        }
    }
}
