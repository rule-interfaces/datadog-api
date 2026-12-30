public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HourlyUsageAttributes: Hashable, Sendable, JSON.Coded {
        public var accountName: String?
        public var accountPublicId: String?
        public var measurements: [Datadog.HourlyUsageMeasurement]?
        public var orgName: String?
        public var productFamily: String?
        public var publicId: String?
        public var region: String?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accountName: String? = nil,
            accountPublicId: String? = nil,
            measurements: [Datadog.HourlyUsageMeasurement]? = nil,
            orgName: String? = nil,
            productFamily: String? = nil,
            publicId: String? = nil,
            region: String? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accountName = accountName
            self.accountPublicId = accountPublicId
            self.measurements = measurements
            self.orgName = orgName
            self.productFamily = productFamily
            self.publicId = publicId
            self.region = region
            self.timestamp = timestamp
        }
    }
}
