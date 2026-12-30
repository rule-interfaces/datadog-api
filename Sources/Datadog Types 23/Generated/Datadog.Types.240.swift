public import Coder
public import Datadog_Types_1
public import Datadog_Types_21
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var journeyRum: Datadog.RUMOperationJourneyRUM
        public var name: String
        public var tags: [String]
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var category: String?
        public var description: String?
        public var displayName: String?
        public var featureIds: [String]?
        public var paused: Bool?

        public init(
            journeyRum: Datadog.RUMOperationJourneyRUM,
            name: String,
            tags: [String],
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            category: String? = nil,
            description: String? = nil,
            displayName: String? = nil,
            featureIds: [String]? = nil,
            paused: Bool? = nil
        ) {
            self.journeyRum = journeyRum
            self.name = name
            self.tags = tags
            self.applicationId = applicationId
            self.category = category
            self.description = description
            self.displayName = displayName
            self.featureIds = featureIds
            self.paused = paused
        }
    }
}
