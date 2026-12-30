import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionFilterAttributes: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.RetentionFilterAttributes.FilterType.spansSamplingProcessor)
        public let filterType: Datadog.RetentionFilterAttributes.FilterType
        public var createdAt: Int64?
        public var createdBy: String?
        public var editable: Bool?
        public var enabled: Bool?
        public var executionOrder: Int64?
        public var filter: Datadog.SpansFilter?
        public var modifiedAt: Int64?
        public var modifiedBy: String?
        public var name: String?
        public var rate: Double?
        public var traceRate: Double?

        public init(
            createdAt: Int64? = nil,
            createdBy: String? = nil,
            editable: Bool? = nil,
            enabled: Bool? = nil,
            executionOrder: Int64? = nil,
            filter: Datadog.SpansFilter? = nil,
            modifiedAt: Int64? = nil,
            modifiedBy: String? = nil,
            name: String? = nil,
            rate: Double? = nil,
            traceRate: Double? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.editable = editable
            self.enabled = enabled
            self.executionOrder = executionOrder
            self.filter = filter
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.name = name
            self.rate = rate
            self.traceRate = traceRate
            self.filterType = .spansSamplingProcessor
        }

        private init(
            filterType: Datadog.RetentionFilterAttributes.FilterType,
            createdAt: Int64?,
            createdBy: String?,
            editable: Bool?,
            enabled: Bool?,
            executionOrder: Int64?,
            filter: Datadog.SpansFilter?,
            modifiedAt: Int64?,
            modifiedBy: String?,
            name: String?,
            rate: Double?,
            traceRate: Double?
        ) {
            self.filterType = filterType
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.editable = editable
            self.enabled = enabled
            self.executionOrder = executionOrder
            self.filter = filter
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.name = name
            self.rate = rate
            self.traceRate = traceRate
        }
    }
}

extension Datadog.RetentionFilterAttributes.FilterType {
    public var description: String { rawValue }
}

extension Datadog.RetentionFilterAttributes {
    public enum FilterType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case spansSamplingProcessor = "spans-sampling-processor"
    }
}
