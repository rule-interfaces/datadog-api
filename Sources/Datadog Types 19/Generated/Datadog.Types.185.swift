public import Coder
public import Datadog_Types_1
public import Datadog_Types_15
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageBillableSummaryHour: Hashable, Sendable, JSON.Coded {
        public var accountName: String?
        public var accountPublicId: String?
        public var billingPlan: String?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var numOrgs: Int64?
        public var orgName: String?
        public var publicId: String?
        public var ratioInMonth: Double?
        public var region: String?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var usage: Datadog.Indirect<Datadog.UsageBillableSummaryKeys>?

        public init(
            accountName: String? = nil,
            accountPublicId: String? = nil,
            billingPlan: String? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            numOrgs: Int64? = nil,
            orgName: String? = nil,
            publicId: String? = nil,
            ratioInMonth: Double? = nil,
            region: String? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            usage: Datadog.Indirect<Datadog.UsageBillableSummaryKeys>? = nil
        ) {
            self.accountName = accountName
            self.accountPublicId = accountPublicId
            self.billingPlan = billingPlan
            self.endDate = endDate
            self.numOrgs = numOrgs
            self.orgName = orgName
            self.publicId = publicId
            self.ratioInMonth = ratioInMonth
            self.region = region
            self.startDate = startDate
            self.usage = usage
        }
    }
}
