public import Coder
import Coder_Macros
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationListMeta: Hashable, Sendable, JSON.Coded {
        @Named("totalCount")
        public var totalCount: Int64

        public init(totalCount: Int64) {
            self.totalCount = totalCount
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationResourcesDeleteAttributes: Hashable, Sendable, JSON.Coded {
        @Named("resourceIds")
        public var resourceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(resourceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.resourceIds = resourceIds
        }
    }
}
