#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bol_Advertising
    import Bol_Advertising_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Origin`() {
            Self.record("Bol.Advertising.origin", expected: 1) { Benchmark.consume(Bol.Advertising.origin) }
        }
    }
#endif
