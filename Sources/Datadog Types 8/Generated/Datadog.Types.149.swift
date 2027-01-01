import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTiming: Hashable, Sendable, JSON.Coded {
        public var dns: Double?
        public var download: Double?
        @Named("firstByte")
        public var firstByte: Double?
        public var handshake: Double?
        public var redirect: Double?
        public var ssl: Double?
        public var tcp: Double?
        public var total: Double?
        public var wait: Double?

        public init(
            dns: Double? = nil,
            download: Double? = nil,
            firstByte: Double? = nil,
            handshake: Double? = nil,
            redirect: Double? = nil,
            ssl: Double? = nil,
            tcp: Double? = nil,
            total: Double? = nil,
            wait: Double? = nil
        ) {
            self.dns = dns
            self.download = download
            self.firstByte = firstByte
            self.handshake = handshake
            self.redirect = redirect
            self.ssl = ssl
            self.tcp = tcp
            self.total = total
            self.wait = wait
        }
    }
}
