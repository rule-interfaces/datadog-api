public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleAggregatedConnectionResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var bytesSentByClient: Int64?
        public var bytesSentByServer: Int64?
        public var groupBys: [String: [String]]?
        public var packetsSentByClient: Int64?
        public var packetsSentByServer: Int64?
        public var rttMicroSeconds: Int64?
        public var tcpClosedConnections: Int64?
        public var tcpDeliveredCe: Int64?
        public var tcpEstablishedConnections: Int64?
        public var tcpProbe0Count: Int64?
        public var tcpRcvOooPack: Int64?
        public var tcpRecoveryCount: Int64?
        public var tcpRefusals: Int64?
        public var tcpReordSeen: Int64?
        public var tcpResets: Int64?
        public var tcpRetransmits: Int64?
        public var tcpRtoCount: Int64?
        public var tcpTimeouts: Int64?

        public init(
            bytesSentByClient: Int64? = nil,
            bytesSentByServer: Int64? = nil,
            groupBys: [String: [String]]? = nil,
            packetsSentByClient: Int64? = nil,
            packetsSentByServer: Int64? = nil,
            rttMicroSeconds: Int64? = nil,
            tcpClosedConnections: Int64? = nil,
            tcpDeliveredCe: Int64? = nil,
            tcpEstablishedConnections: Int64? = nil,
            tcpProbe0Count: Int64? = nil,
            tcpRcvOooPack: Int64? = nil,
            tcpRecoveryCount: Int64? = nil,
            tcpRefusals: Int64? = nil,
            tcpReordSeen: Int64? = nil,
            tcpResets: Int64? = nil,
            tcpRetransmits: Int64? = nil,
            tcpRtoCount: Int64? = nil,
            tcpTimeouts: Int64? = nil
        ) {
            self.bytesSentByClient = bytesSentByClient
            self.bytesSentByServer = bytesSentByServer
            self.groupBys = groupBys
            self.packetsSentByClient = packetsSentByClient
            self.packetsSentByServer = packetsSentByServer
            self.rttMicroSeconds = rttMicroSeconds
            self.tcpClosedConnections = tcpClosedConnections
            self.tcpDeliveredCe = tcpDeliveredCe
            self.tcpEstablishedConnections = tcpEstablishedConnections
            self.tcpProbe0Count = tcpProbe0Count
            self.tcpRcvOooPack = tcpRcvOooPack
            self.tcpRecoveryCount = tcpRecoveryCount
            self.tcpRefusals = tcpRefusals
            self.tcpReordSeen = tcpReordSeen
            self.tcpResets = tcpResets
            self.tcpRetransmits = tcpRetransmits
            self.tcpRtoCount = tcpRtoCount
            self.tcpTimeouts = tcpTimeouts
        }
    }
}
