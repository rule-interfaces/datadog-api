import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsSSLCertificateSubject: Hashable, Sendable, JSON.Coded {
        @Named("C")
        public var c: String?
        @Named("CN")
        public var cn: String?
        @Named("L")
        public var l: String?
        @Named("O")
        public var o: String?
        @Named("OU")
        public var ou: String?
        @Named("ST")
        public var st: String?
        @Named("altName")
        public var altName: String?

        public init(c: String? = nil, cn: String? = nil, l: String? = nil, o: String? = nil, ou: String? = nil, st: String? = nil, altName: String? = nil) {
            self.c = c
            self.cn = cn
            self.l = l
            self.o = o
            self.ou = ou
            self.st = st
            self.altName = altName
        }
    }
}
