public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageBillableSummaryBody: Hashable, Sendable, JSON.Coded {
        public var accountBillableUsage: Int64?
        public var accountCommittedUsage: Int64?
        public var accountOnDemandUsage: Int64?
        public var elapsedUsageHours: Int64?
        public var firstBillableUsageHour: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastBillableUsageHour: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var orgBillableUsage: Int64?
        public var percentageInAccount: Double?
        public var usageUnit: String?

        public init(
            accountBillableUsage: Int64? = nil,
            accountCommittedUsage: Int64? = nil,
            accountOnDemandUsage: Int64? = nil,
            elapsedUsageHours: Int64? = nil,
            firstBillableUsageHour: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastBillableUsageHour: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            orgBillableUsage: Int64? = nil,
            percentageInAccount: Double? = nil,
            usageUnit: String? = nil
        ) {
            self.accountBillableUsage = accountBillableUsage
            self.accountCommittedUsage = accountCommittedUsage
            self.accountOnDemandUsage = accountOnDemandUsage
            self.elapsedUsageHours = elapsedUsageHours
            self.firstBillableUsageHour = firstBillableUsageHour
            self.lastBillableUsageHour = lastBillableUsageHour
            self.orgBillableUsage = orgBillableUsage
            self.percentageInAccount = percentageInAccount
            self.usageUnit = usageUnit
        }
    }
}
