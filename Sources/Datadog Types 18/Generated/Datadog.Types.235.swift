public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftSentinelDestination: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var dcrImmutableId: String
        public var id: String
        public var inputs: [String]
        public var table: String
        public var tenantId: String
        public let type: Datadog.MicrosoftSentinelDestination.TypeValue
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var clientSecretKey: String?
        public var dceUriKey: String?

        public init(
            clientId: String,
            dcrImmutableId: String,
            id: String,
            inputs: [String],
            table: String,
            tenantId: String,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            clientSecretKey: String? = nil,
            dceUriKey: String? = nil
        ) {
            self.clientId = clientId
            self.dcrImmutableId = dcrImmutableId
            self.id = id
            self.inputs = inputs
            self.table = table
            self.tenantId = tenantId
            self.buffer = buffer
            self.clientSecretKey = clientSecretKey
            self.dceUriKey = dceUriKey
            self.type = .microsoftSentinel
        }

        private init(
            clientId: String,
            dcrImmutableId: String,
            id: String,
            inputs: [String],
            table: String,
            tenantId: String,
            type: Datadog.MicrosoftSentinelDestination.TypeValue,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            clientSecretKey: String?,
            dceUriKey: String?
        ) {
            self.clientId = clientId
            self.dcrImmutableId = dcrImmutableId
            self.id = id
            self.inputs = inputs
            self.table = table
            self.tenantId = tenantId
            self.type = type
            self.buffer = buffer
            self.clientSecretKey = clientSecretKey
            self.dceUriKey = dceUriKey
        }
    }
}

extension Datadog.MicrosoftSentinelDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MicrosoftSentinelDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case microsoftSentinel = "microsoft_sentinel"
    }
}
