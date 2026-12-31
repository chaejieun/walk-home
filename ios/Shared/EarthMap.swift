/// 가로 180 × 세로 90칸 지구. NASA Blue Marble 사진을 11가지 색으로 줄인 것
enum EarthMap {
    static let columns = 180
    static let rows = 90

    /// 칸마다 색 번호 (0 얼음 ~ 10 숲, 4~9는 바다)
    static let cells: [UInt8] = decode(packed)

    /// "a3b" → 0, 0, 0, 1
    private static func decode(_ text: String) -> [UInt8] {
        var cells: [UInt8] = []
        cells.reserveCapacity(columns * rows)
        var color: UInt8 = 0
        var count = 0
        var started = false
        func flush() { if started { cells.append(contentsOf: repeatElement(color, count: max(count, 1))) } }
        for byte in text.utf8 {
            if byte >= 97 {
                flush()
                color = byte - 97
                count = 0
                started = true
            } else {
                count = count * 10 + Int(byte - 48)
            }
        }
        flush()
        return cells
    }

    private static let packed = [
        "h2g2h3g4h3g2h7g38hgh10i48hi25h7g9h14g2fh8g2hg12f10gf23e5f2g3h17i8h2i2h34i18h7g3f8g3h11f58e3f3g2fg3f10gh65i12h2",
        "g2f2ef4h3g7f3g21h3g11f7e4b4a2b4e8b4a6b2ef2efg3h2g10hihih4g6f22g4hg3h17gf4g14f4g5h19g5f4e7baba11ba25be3fg3f2e26",
        "b2e16babe2fg4h12gf10g8f7gf5g3h11g3f4e3be2b3eb2a9b4a24be2f5g4f2e2aba2b3e5f3e8f11e3f2eb6e2f5g6f4e13f8ef4e3f5h10g",
        "2fe3b7eb6eb2a5e3ba25be2f4g7f2eb2e24bef2e6f2e5ba2b4e10f2e19f6ef6gh9g3fe3b5ab3e2baeb2ab5efe2f2e5a19bef2g2h4g5f2e",
        "21a2be4fe3fe3ba12be6fe3feb3febf2e11f8e2f3g2h6g3f3e2ba5b3abebaba2ea2ba4ef2g2f2e3a16be2f2g11f3e19babefe3baef2eba",
        "19ba3bgf4b2defgf4e6f3e10b6e4f4e5be2a7beb2abeba8b2ef2e3b2a15ef7g9f2e5b2e11b2e5ba2ba28ba10b4gfe2fef3ebe6ba13ba17",
        "ebaba2bea2beba4bf3e3b2a12be2fef4gh2g6f4b4dkb4e6b2eb2a3ba2ba55b3e2b2a9ba10ba19e4ba4be4ba9be3fe6f2gh3gfe5b3k6d2b",
        "2efkeb2a10ba53eba2e2b4ab2a2db2a10b3a17be2b2a4b2e5a6e2f4e3b3de2fg5fe3gdbk2ifk5gf2bdkdb2d2b6a25b2a29e7fdbd3aba2b",
        "ab2d2b2a3ba2b2aba9be2b2e2be2ba2be2f4ea4ef2g3fe2f3efe4f3e4d3k2f2k7d4k2d4bdkdb2a8b12a3bdb3aba25be7dkd2kbadb3a3bd",
        "2bd2k3d2k2db3a5e8a3be4fg5ebabfg4f7gf2e8gb2k4efk2hkjk11dbd5ba2b6d8b9db7a10e2b2ab3efgfge7fbfkde3ghgfb5d3k4dk2d3b",
        "a3be8abd2efb2efg3h2gf2g4f4g3f2e2fe2fe4fkh2k3fefk16d2kd2b4d3b2d3kdk8dbabdb11e2beb2e3b2fhgfh6gfe6f2efghih3gfgdb4",
        "k2d2k3d3kd3b2fe7dk4dcfefgh3g6f2g5fe3f2e2k2e5f2k2fefk17d4kd3b3d5k3dk6db3a8b3e9bacgh2gfh8gfe3f3hi2h5g2fg2dkjkd5k",
        "11dbdfefk9fe2fgh2g4f2g6f4gf2gfkfe4kgfef2k15d8k2dc2d8kdk6dbd9b2de10ad2hig3h2g5f3ghi2j2i3h7gf3dk2dbd2cdcdk5j2k5f",
        "hk6jk4e2fh5g6h3g2hfe2k2ek2fefk24d3kd9k4dk2d2bdk15dbd2kfefe4bfhjhi2hg3fh2i3j10i2h5g2f2kd2k2bd3cd3k4jk9j4ikjg2e3",
        "g2i2h5g2h4ijgfe3fkg2k26d13kd3bd4cdk6dk12g2e6fhj3hij2ih2j16i2h5g2f2hk5d7k4j4k4j3khfe2fk2fef3hi4h2g2h2i2j2gfe3fg",
        "k23d19cac2dc2d4k2d5k10fgef5ij5ij22i5hg3f2jkdk3d7k4j3k9hef5e4hi4h2g3hi7hf2k22d22c3dc2d11kd2k6fef2hg3j7ij23i4h2g",
        "3fk5d9k4jkj2k6gkgfe5fgiji3h2g5hihi2ji3egk6fhk7efgfk3d2fec3dc3d10cd5c8d6k5gfef4ij9ij21i4h3g4k2d14k2jk8e2fefh2ih",
        "fgij3ih3gfg3hi2jig2k6fhfgkefk5f6gk3e2c3dc3d20c4d5k4h3gfkghj11ij21i5h3g3k2d13kd2kdk5ge2fhij5ih2j3i3gf2gh3ij3hgk",
        "d4f5gkf2k2gdgk2dkgkdk2de2c6d4c17d4kd2k4g6fj13ij27i4gk2d6kd5k3dk6geg2ij13i2hf4ghij3ihgd4f2g2f2g3fk2ed3cd8e2c6d2",
        "cacdc10dc4d5kf2gkfgf4kgj9ij5ij28i2gd12k11fgi2j13ihg2f2g3hij2hi2fd3f4gde2fg4efd5c2d4f2d3c4dca2c12d2cd3kd3fe2k2f",
        "efgkghj7i3j3iji2jihj25ihfd2cd8k10g2i2j9i4h2g6hij3h2i2ged3c5e3ghg2f2g2f2c5dc8d6c9d2cdkdk4d3fe2kfeg2kghj8hij4i3h",
        "gj24i5gfdc2d6k10fehj4i2j8ihg4hg2ij3ihi2hfd2c8bef3efg2f3c6dc9d3kdcdc5d4k7d4e4kgh2fhj7hgj6i4j20i8h2gfd4cd3k9fefi",
        "j4i2j7ihg3h2i2hij3i2hgfd2c11bec4bdbc18d3kdc3d6k11de4fhi2fgj7i2j10i2j19i8h2gfedkd3k3fef2e2g2egjij12ihgh2ij3ij4i",
        "hgfec29ebc2dc8d2k2d6kdk12e4gi3g2j20i6j15i7h3fdfk2d4fef3ge2kegj14igh2j9ihgfc24ec7eb3c8d4k19fe3gi3jighij20ihghi2",
        "j2ij10ij2i4h4f3k2d2kfgh2g3efefij12ih3ij9igfbc24e2dc5bebefe3dc2d7k16f4gjh2ijifhj24ih2i4j12i3h6fgfkd2kfh2fe2f2gf",
        "efij11ih2ij10igec26edc9dg3ed3k21fehi2j3ij2ighj4ij10ij2ij2i3j3ihgij13i3h5g2fk4g2fekgh2g2kgfgij9ihgij5ij3i2gbc26",
        "dec9dg3f2k8gf2k7gf2e3g2ij6i3g2i2j3iji2j4ig2hi2h3ij4i3j13i3h4g4hk4f2hkhihih2g2kgh3j6ih2ij6i2h2g2ec26de2c6abgh2g",
        "3ek6gf4k6ef2eg2hghj8ihghjij7ijh3i5j2ij20i2h6ghg2h2k6g2f4gh3ihehj4ih3ij6i2g4fc14ac12dedc5fgh4ghf2kd2kg3f3k6ge2f",
        "gigkihj7ihghji2j8i3hj28i3h7g2h3g2k4fefgh3ijhfghj3ih3ij8hgigd5c21d3edc3dg2h7gfkd2g6fefk5feghihkghj4ij2ihgij13i2",
        "j27i5h6g3h2ihg2k2f2gh2f2gigf3ij4hghij10hfk4d5c6dc2d2c4dk2d3f5ghi3h2igegkdg6f2ekgk4fhihgf2hj4ij2h2ij9i2j10i2jij",
        "19i5h5g2h7fkg5kdkf3efhij4ih2ij9iegk6dk2d7k2d4kdk3d2edcbgh2i6gf2kdghg4fgefefk2fghgfe2fgj4ijihjij7hi2hi2j11i2jij",
        "14iji3h7g2h7g2hgfgk8fg2hji2jih3i2j5i2gek26d3c3fjih3i4hf4gh4gf2ehe2fe2f5hg2j3ih3ghg3ij4i2jih2j5ij6h2i2j10i7h9g3",
        "h5gf2g2k10e3hihi4h4i3h2ijigk26d3cdij2ig2i4hf3gkh3g3fefge4f5ghkij2hi2h2g4h2ihij4ihij11ighi2j6i13h6g2h4g2fg4hk12",
        "f2gh2i3hgh3ihgij2ig2khgh2gfk14d2kdc3fj3ihg2h4f2gh7gfhekhe5gkfhjhgjihji2hgi2hih2ghi2ji4j12igij5i14h7g6f3g3fk14e",
        "fih2i2hg2h2i3j3i6ji2gf2k12d6fhj3i3hg2h2fgh2i4g2ifgkgke4k3hj2gfh3i3ghi3jhg3hi6j13ihi18h8g6f2g4k13jkdegi5hgh4iji",
        "3j7ihgfk13d3kghj4i3h2gh2g2i6h2ijfgk2e2gkjk2g2hgfg2hi2hghi2j2hgf2hi5hij13i2ji19h5g7f5k17f2ghi6hi3h4ij4i2hg2k11j",
        "kd2kghij4i4hgh2gij2i3jhi4fk2fefk3gfhg3efifg4f2gh2f3gi7j19i16h4g3h5g4fk18d2fgh2ij5i2hgh2i2ji4hfk11d4fhi2j2igh2i",
        "2h3ihj4ij2hijijhfk2fegk2egkhjhgfh2k3gf4gf3g2h4ij10hij9i5j2i8h2g3h11dk19d3gij6ih2g2hi2ji2j2igfk9d4kfhi3jhf2h6g2",
        "j7hij4gfke6f2gh2ihf2gk4f2ghf4g4hij9ihij9ih2i2j2i7h3g2h9ihifdk16d5kij6ih2g2hi3hij2ihfgk9d3kfhi2hih2fgh5fgj7hj6h",
        "fkfdfe2fg2hihgfe2k5hj2hf3gh3j3ijijihi2h2gij8ihgi7h3ih2g3hi3h3i5hek15d6hij6ihg3hi3j5igfk8d3k2gh3ihih2f2gh3gij7i",
        "j8hg5fg3fe5fg2ehgfgh2g4hij4igh2ij2i2ghj8i2h2ih10g3h2i3h4i4jgdk14d5khj7ihg2h2i2j6igfk8d2kd2fg2hghi2hgegh3gj8hj7",
        "ij2ihi2hf2e10fg2f2g3hihfgh4gfgi3j3h2j4i2ji3hi3h7g5h2i2h6i2j2ifdk11d6khi2j6ihg2h3ij6igfdk6d3kd2fghgfhi2h2fh2ghi",
        "j5ijihj2i2j2ij2i3j2ife4d3e3kfgijig4h2g6f3ghij7i3hfg3hi3h7g4h9i3j2i2gd3k6d8kh2i2j6ihg3h2ij6ifd14g3fkhi3gfhg2hij",
        "6ighj11ij2he2fd5e3df3gihg2hihg2hg3f4gj7i2h4g4hi3h6g4h7i8h2ifd3k5d6k2fgi2j5i2hg2h3ij7fd12kf3d2khji2fgh2ghi2j6h2",
        "j11g3e2d8fd3e3fg2hihihfg3f5ij6i2jih2i3h3ghih6g3h5i10h2ij2fc2dk4d6kdfgi3j5ih2g2hij7iedcd9kf2gfd2kijig2hg4hi2j5g",
        "ij10hfe3fd12fe2fg2fgfgifg5f3j6i11h11g3h5i3h2i4hgij3hc2dk4d5k2dfh2i2j6i2hghij5ihgfecd2c3d4f2g2fd2hjih2ih2g3hi3j",
        "3igij6i2j2ifed13cd2fe2gfefg7h2f2ij7ij2i8h7g6h15iji3gc2dkdk2d4k2f2ghij7i2h3ij6g2ihecd2c3d5g4dkhjihi4h2gh2i6hij6",
        "i2h2ifd12c2d4fef5gf2h2i2hf2j13ihi5h5g8h4gh10i2higcd2k8fefgh2ij7ih2ghi2j5g2jhfdc4d5fgh2gdgij7ih2gh2i5gij5ij2ihf",
        "ed12c2d5fihf3gf2hi3gfgj12i3ghi5h5ghg9h13idcd4k6eg3hi3j5i2hg2h2i3j2h2j2ifbc3d5fegi2hf2ij6i2h3gh4i2giji3hij4hed1",
        "1c3d5ki2gf2g4hi2hfhj13ijih2i5h6g8h5gh6i3d6k5f2h3ihg3hj2i3h2gh2i4h2j3igedc2d4kf2hjihfghj4i6h2gh6ghg4ij5gd11c4d4",
        "ki2gf2g4fhig2j18i6h6g6h13i4d7k3f2gh4f2ghgi4h2g2h2i3h3j3igfed6g2fijigfgiji3hij2i3hg2h4f2hgf3gj6fd12cd4khihfefgf",
        "hgfh2ghj20i3h7g7h13i2hd6k4egh2i4h2ghi3h2g3h4ghi2j3i2hed5ghgfij2geghi2h2ij3i3h2g2hghghi3h3j3ihgfkd3fe4d7k2hjigf",
        "2gf2gfg3j22i2h4ih4g5h14igd6k2fegi2j4i3hi2h3g3h6ij6i2gfefghi2ghj3hfh5ij2i6hg3h5i5j4h2gkh4i2gf2ed4k2hjijigf2gf5g",
        "hij3ij16i9h2g3h5g3h7ih2d3kdk2fegij8i4h3g3h5ij9ihgi2hi2hij3hghg2hij4i5hgfh7i4j7ij8igfk5iji2jigf8ghj3i2j3ij15i5h",
        "2g3h3i2h2g2h2ih3ighd4kf2efij10i3h3g7hij7i2j4g2h3j3hg4h2ij4i5hg2h9i8j12igf2efi3j3hgfe3k2g2h4ijij18i5hg4h3i2h3gh",
        "7fkd4fe3ij12i3h2g4h4i2hj4i3j3ig2ijijihg4h3ij5ih4g9h4ihi6j12gfg2ji3j2i2fe2g4e2f2ghj21i2h3g5h2i5h3g3h2fgd4e2fhj1",
        "3i4h2g2h8i6j4i2j4ig8hi2j4ih3g11h7i8j6ijigkghi3j2i2gedke3f2gij22i3h3g5h3i5h3g4fkd3e3fij13i4h2g3h6i2hi2j3i3j5igf",
        "8ghi2j2ih7gh3g6h7i7ji7g2hi2j5igdfe2f2hj13ij9i4h3g5h3i8h4g2d4e3fij14i3h3g4h5i2ghi5j5ih2ghg6h2i3hge2fg3h8g7h7i6h",
        "3i2hfgi3j3ihef6h2j11i6jij2i3h4g6h2i11h2gfbd2fe5fhi6j5i5h4g3h9i5j3i16hgfe3fg2h8g8h12g3h2ihg2i6ge6fjij10i14h3g5h",
        "4i4j3i5hgfd2fe4fe2f6gijih2ih2i3h4gf3g3h4gh5i3j3ihg2hi6ji2g2fe3gh2ih10ghg3h4i2hg6h3ih2i4h2ge4fij8i10h2gh3i2h2g6",
        "h5i4j6i2h2f2k2e5f3ghg2fg2fg2h2jhi3h4g2f4g4h3g4hij4igfg3h3ij3ijihge2fghi6h12ihi3h4g5h5ih2ige3fij10i3h5ghg2fg3h4",
        "g5h4i5j7i3hfebf2g5h5g2f3hi2j2hi3h4g4hg2hi2ji2h2i2j6h2i4hiji2jih4gf2gi2ji5h8i10h4g4h5i3gfgij9iji3h4g5hg3h4i3hih",
        "i8j9i4hg2hih3i2h2g5hg2hg2i3j2i2h2g2h2i3j28ig6f2gi4h2ihi13jiji4h3g4h5j10iji5h3g7h5ihi5j8ij3ij9i2h10ghg2hg2f2g3f",
        "hih4i6j32i2ji2gf5hi20j4i4h2g6h2i2j7i2h8g7h4i5j21ij4i3h6gf2g2f3g3hgh3i3hi2j38i4h2g3f2ghi27h4g8hi2ji3h2g13h3i7j2",
        "1i7h3g2fe4fg5hi4j17ij20i2j5i3h8g2h5g4hih9i4hi2h7g3fg7h3g9h4ih5i6j18i8h3gfe2b3e2fghi2j21ig2hi3h2j8hij2i2hg3f2hi",
        "h3g13feabeb2fgfe2fg2fe2fefb2fg22h19i29h2gf2eba3fefg2h3i7j13ijihi2hg2iji6hfhih2feb2a4b2e4f5ba18ba11b4ef2g8hgh4i",
        "2h10i9h7gh5i6h3g4f3eb3a4e2fg2h5i6jij6ihg2hf2gf3e2bef2gf2eb2abea17eba39b2e2f2g3hghf2gh5i2h2ih3i7h2g5f2g4f3e4f3e",
        "6ba7e2f3g3h5i8hfb2a89ef3g2e2g2h3ih3ih2i4h2g3f3b2e10ba7b2eb2aba7e8f2g6hg2ea94be6f6g3h4feb2a42e13fefea95e16fe2a5",
        "3b3e2be3ba98eb5e2a99a99a99a99a99a99a99a99a99a99a90",
    ].joined()
}
