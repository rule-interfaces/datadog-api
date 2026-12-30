public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1Organization: Hashable, Sendable, JSON.Coded {
        public var billing: Datadog.OrganizationBilling?
        public var created: String?
        public var description: String?
        public var name: String?
        public var publicId: String?
        public var settings: Datadog.OrganizationSettings?
        public var subscription: Datadog.OrganizationSubscription?
        public var trial: Bool?

        public init(
            billing: Datadog.OrganizationBilling? = nil,
            created: String? = nil,
            description: String? = nil,
            name: String? = nil,
            publicId: String? = nil,
            settings: Datadog.OrganizationSettings? = nil,
            subscription: Datadog.OrganizationSubscription? = nil,
            trial: Bool? = nil
        ) {
            self.billing = billing
            self.created = created
            self.description = description
            self.name = name
            self.publicId = publicId
            self.settings = settings
            self.subscription = subscription
            self.trial = trial
        }
    }
}
