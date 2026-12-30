public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostByOrgAttributes: Hashable, Sendable, JSON.Coded {
        public var accountName: String?
        public var accountPublicId: String?
        public var charges: [Datadog.ChargebackBreakdown]?
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var orgName: String?
        public var publicId: String?
        public var region: String?
        public var totalCost: Double?

        public init(
            accountName: String? = nil,
            accountPublicId: String? = nil,
            charges: [Datadog.ChargebackBreakdown]? = nil,
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            orgName: String? = nil,
            publicId: String? = nil,
            region: String? = nil,
            totalCost: Double? = nil
        ) {
            self.accountName = accountName
            self.accountPublicId = accountPublicId
            self.charges = charges
            self.date = date
            self.orgName = orgName
            self.publicId = publicId
            self.region = region
            self.totalCost = totalCost
        }
    }
}
