import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostMeta: Hashable, Sendable, JSON.Coded {
        public var agentChecks: [[JSON]]?
        public var agentVersion: String?
        @Named("cpuCores")
        public var cpuCores: Int64?
        @Named("fbsdV")
        public var fbsdV: [JSON]?
        public var gohai: String?
        public var installMethod: Datadog.HostMetaInstallMethod?
        @Named("macV")
        public var macV: [JSON]?
        public var machine: String?
        @Named("nixV")
        public var nixV: [JSON]?
        public var platform: String?
        public var processor: String?
        @Named("pythonV")
        public var pythonV: String?
        @Named("socket-fqdn")
        public var socketFqdn: String?
        @Named("socket-hostname")
        public var socketHostname: String?
        @Named("winV")
        public var winV: [JSON]?

        public init(
            agentChecks: [[JSON]]? = nil,
            agentVersion: String? = nil,
            cpuCores: Int64? = nil,
            fbsdV: [JSON]? = nil,
            gohai: String? = nil,
            installMethod: Datadog.HostMetaInstallMethod? = nil,
            macV: [JSON]? = nil,
            machine: String? = nil,
            nixV: [JSON]? = nil,
            platform: String? = nil,
            processor: String? = nil,
            pythonV: String? = nil,
            socketFqdn: String? = nil,
            socketHostname: String? = nil,
            winV: [JSON]? = nil
        ) {
            self.agentChecks = agentChecks
            self.agentVersion = agentVersion
            self.cpuCores = cpuCores
            self.fbsdV = fbsdV
            self.gohai = gohai
            self.installMethod = installMethod
            self.macV = macV
            self.machine = machine
            self.nixV = nixV
            self.platform = platform
            self.processor = processor
            self.pythonV = pythonV
            self.socketFqdn = socketFqdn
            self.socketHostname = socketHostname
            self.winV = winV
        }
    }
}
