#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Datadog_Types_1
    import JSON
    import Testing

    extension Allocations {
        private static func read(_ alternatives: Datadog.Alternatives<Int>, _ bytes: [Byte]) -> Int? {
            let span = bytes.span
            var input = JSON.Span.Stream(span)
            do throws(JSON.Error) { return try alternatives.parse(&input) } catch { return nil }
        }

        @Test
        func `Parse of alternatives`() {
            let alternatives = Datadog.Alternatives<Int>(read: { _ in 0 }, write: { _ in JSON.null })
            let bytes = "null".utf8.map(Byte.init(bitPattern:))
            Self.record("Datadog.Alternatives.parse(_:)", expected: 0) {
                Benchmark.consume(Self.read(alternatives, bytes))
            }
        }
    }
#endif
