public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomCostsFileMetadataWithContent: Hashable, Sendable, JSON.Coded {
        public var aiProvider: Bool?
        public var billedCost: Double?
        public var billingCurrency: String?
        public var chargePeriod: Datadog.CustomCostsFileUsageChargePeriod?
        public var content: [Datadog.CustomCostsFileLineItem]?
        public var name: String?
        public var previewUnavailableReason: String?
        public var providerNames: [String]?
        public var status: String?
        public var uploadedAt: Double?
        public var uploadedBy: Datadog.CustomCostsUser?

        public init(
            aiProvider: Bool? = nil,
            billedCost: Double? = nil,
            billingCurrency: String? = nil,
            chargePeriod: Datadog.CustomCostsFileUsageChargePeriod? = nil,
            content: [Datadog.CustomCostsFileLineItem]? = nil,
            name: String? = nil,
            previewUnavailableReason: String? = nil,
            providerNames: [String]? = nil,
            status: String? = nil,
            uploadedAt: Double? = nil,
            uploadedBy: Datadog.CustomCostsUser? = nil
        ) {
            self.aiProvider = aiProvider
            self.billedCost = billedCost
            self.billingCurrency = billingCurrency
            self.chargePeriod = chargePeriod
            self.content = content
            self.name = name
            self.previewUnavailableReason = previewUnavailableReason
            self.providerNames = providerNames
            self.status = status
            self.uploadedAt = uploadedAt
            self.uploadedBy = uploadedBy
        }
    }
}
