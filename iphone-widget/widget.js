__parts(); let pixels;
// Galmuri11 by Lee Minseo (SIL Open Font License 1.1), only the letters used here. Hangul: letter, 11 rows of 11 bits. Others: letter, width, 13 rows of 12 bits
const GLYPHS = {}, SIX = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
for (let s = " FAAAAAAAAAAAAAAAAAAAAAAAAAA!EQAQAQAQAQAQAQAQAAAQAQAAAAA\"EoAoAoAAAAAAAAAAAAAAAAAAAAA#IFAFAFAfgKAKAKA/AUAUAUAAAAA%KAAYIkQkgZACAEwJIRIgwAAAAAA&IMASASASAUAIAUAighASgMAAAAA'EQAQAQAAAAAAAAAAAAAAAAAAAAA(EIAQAQAgAgAgAgAgAQAQAIAAAAA)EgAQAQAIAIAIAIAIAQAQAgAAAAA*GAAAAIAqAcAIAcAqAIAAAAAAAAA+IAAAAEAEAEA/gEAEAEAAAAAAAAA,EAAAAAAAAAAAAAAAAAAAAQAgAAA-GAAAAAAAAAA+AAAAAAAAAAAAAAA.EAAAAAAAAAAAAAAAAAAAAQAAAAA/GCACAEAEAIAIAIAQAQAgAgAAAAA0IOARAggggggggggggggRAOAAAAA1GIAYAIAIAIAIAIAIAIAIAcAAAAA2IOARAggAgBAGAIAQAgAgA/gAAAA3IOARAggAgBAOABAAgggRAOAAAAA4IDAFAFAJAJARARAhA/gBABAAAAA5I/ggAgAgAuAxAAgAgggRAOAAAAA6IGAIAQAQAuAxAggggggRAOAAAAA7I/gAgAgBABACACAEAEAIAIAAAAA8IOARAggggRAOARAggggRAOAAAAA9IOARAggggggRgOgBABACAMAAAAA:EAAAAAAQAQAAAAAQAQAAAAAAAAA;EAAAAAAQAQAAAAAQAgAAAAAAAAA<FAAAAEAIAQAgAQAIAEAAAAAAAAA=GAAAAAAAA+AAAAA+AAAAAAAAAAA>FAAAAgAQAIAEAIAQAgAAAAAAAAA?GcAiAiACAEAIAIAIAAAIAIAAAAAAIEAKAKAKARARARAfAggggggAAAABI+AhAgggghA+AhAgggghA+AAAAACJPAQggQgAgAgAgAgAgQQgPAAAAADI+AhAgggggggggggggghA+AAAAAEH/AgAgAgAgA/AgAgAgAgA/AAAAAFH/AgAgAgAgA/AgAgAgAgAgAAAAAGJPAQggQgAgAjwgQgQgQQgPAAAAAHIgggggggggg/gggggggggggAAAAIE4AQAQAQAQAQAQAQAQAQA4AAAAAJHBABABABABABABABAhASAMAAAAAKIgghAiAkAoAwAoAkAiAhAggAAAALHgAgAgAgAgAgAgAgAgAgA/AAAAAMKgIwYwYoooooolIlIlIiIiIAAAANIggwgwgogogkgigighghgggAAAAOJPAQggQgQgQgQgQgQgQQgPAAAAAPI+AhAgggggghA+AgAgAgAgAAAAAQJPAQggQgQgQgQgQiQhQQgPQAAAARI+AhAgggggghA+AkAiAhAggAAAASIOARAgggAQAOABAAgggRAOAAAAATI/gEAEAEAEAEAEAEAEAEAEAAAAAUJgQgQgQgQgQgQgQgQgQQgPAAAAAVIggggggRARARAKAKAKAEAEAAAAAWKiIiIiIiIVQVQVQVQIgIgIgAAAAXIggRARAKAKAEAKAKARARAggAAAAYIggggRARAKAKAEAEAEAEAEAAAAAZH/ACACAEAEAIAIAQAQAgA/AAAAAaHAAAAAAeAhABAPARAhAjAdAAAAAbIgAgAgAuAxAggggggggxAuAAAAAcHAAAAAAOARAgAgAgAgARAOAAAAAdIAgAgAgOgRgggggggggRgOgAAAAeIAAAAAAOARAgg/ggAggRAOAAAAAfGGAIAIA+AIAIAIAIAIAIAIAAAAAgIAAAAAAOgRgggggggRgOgggRAOAhHgAgAgAuAxAhAhAhAhAhAhAAAAAiEAAQAAAQAQAQAQAQAQAQAQAAAAAjGAAEAAAEAEAEAEAEAEAEAEAkAYAkHgAgAgAhAiAkA4AoAkAiAhAAAAAlEQAQAQAQAQAQAQAQAQAQAQAAAAAmKAAAAAAswzIiIiIiIiIiIiIAAAAnHAAAAAAuAxAhAhAhAhAhAhAAAAAoIAAAAAAOARAggggggggRAOAAAAApIAAAAAAuAxAggggggggxAuAgAgAqIAAAAAAOgRgggggggggRgOgAgAgrGAAAAAAsAyAgAgAgAgAgAgAAAAAsHAAAAAAeAhAgAYAGABAhAeAAAAAtGAAQAQA+AQAQAQAQAQASAMAAAAAuIAAAAAAggggggggggggRgOgAAAAvIAAAAAAggggRARAKAKAEAEAAAAAwKAAAAAAiIiIiIVQVQVQIgIgAAAAxIAAAAAAggRAKAEAEAKARAggAAAAyIAAAAAAggggRARAKAKAEAEAIAwAzHAAAAAA/ABACAEAIAQAgA/AAAAA→MAAAAAgAQAIf8AIAQAgAAAAAAAA", i = 0; i < s.length; i += 28) GLYPHS[s[i]] = [SIX.indexOf(s[i + 1]), Array.from({ length: 13 }, (_, r) => SIX.indexOf(s[i + 2 + r * 2]) * 64 + SIX.indexOf(s[i + 3 + r * 2]))];
for (let s = "가/ECIEQIgRBDCEIIgWAgBA각/ECIEYQhBcCAA/4AQAgBA간/ECIEQQxBcCAEgJACAH/A갈/ECIEYQvBAAf8AJ/yAH/A감/ECIEYQhBcCAA/5ASAn/A값/ECIEYQhBcCAAkh5CVHxA갔/ECIEYQhBcCAEIgRBVERA강/ECIEYQhBcCAAfxASAj+A같/ECIEYQvBAAf8gB/yAH/A개/UCoFQKgVBOCUIohWCgFA거/ECIEQIgXBCCEIIgWAgBA건/ECIEQThBcCAEgJACAH/A걷/ECIFwQhBcCAA/5ACAH/A걸/ECIFwQvBAAf8AJ/yAH/A검/ECIFwQhBcCAA/5ASAn/A겁/ECIFwQhBcCAAgJ/yAn/A것/ECIEQThBcCAECIEA2GDA게+UEoJQSg9BKEUIohWCgFA겠+UEoPQiiFYKAAIgRBVERA견/ECIFwQhHcCAEgJACAH/A결/EC4EQTvBAAf8AJ/yAH/A계+UEoJQeglBKF0IohWCgFA고f8AIAQAgBAiBECQEH/wAA곧f8AIEQIgQf/AA/5ACAH/A골f8AIEQIv/gAf8AJ/yAH/A공f8AIEQIgQf/AAfxASAj+A광fkBICYkhBf6AAfxASAj+A국f8AIAQAv/ggBA/4AQAgBA귀fkBICQEgBf6CEEIIQQghA그f8AIAQAgBACAIAQAH/wAA극f8AIAQAgAf/AA/4AQAgBA근f8AIAQAgAf/AAgBACAH/A글f8AIAQAv/gAf8AJ/yAH/A금f8AIAQAgAf/AA/5ASAn/A급f8AIAQAgAf/AAgJ/yAn/A기/ECIEQIgRBCCEIIgWAgBA길/ECIEQQvBAAf8AJ/yAH/A까/kRIiREiJETREiJEUQgBA꺼/kRIiREiPESREiJEUQgBA꼭e8EIIQYgQf/AA/4AQAgBA꼽e8EIIQYgQf/AAgJ/yAn/A꽉7kRIiZUghf6AA/4AQAgBA끄e8EIIQQghBCEIIQAH/wAA끝e8EIIQQv/gAf8gB/yAH/A낌/kRIiSIkRRCAA/5ASAn/A나gFAKAUAoBQDgFAKAX8gBA난gFAKAUA4BfyAEgJACAH/A날gFAKAcAv5AAf8AJ/yAH/A남gFAKAcAoBfyAA/5ASAn/A났gFAKAcAoBfyAEIgRBVERA낳gFAKAcAoBfyBA/4fBBB8A내gVAqBUCoFQOgVAqBX6gFA냅gVAqB0CoFfqAAgJ/yAn/A냐gFAKAUA4BQCgFAOAX8gBA넣gFAKH0AoBfyBA/4fBBB8A네gVAqBUCo9QKgVAqBX6gFA넵gVAqPUCoFfKAAgJ/yAn/A녁gFB6AUHoBfyAA/4AQAgBA년gFB6AUHoBfyAEgJACAH/A노QAgBACAEAIAf8CAEH/wAA논QAgBAD/gQf/AAgBACAH/A놓QAgBAD/gQf/BA/4fBBB8A뇌gFAKAUAoBfyEEIIQX+gBA누QAgBACAH/AA/+CAEAIAQA눈QAgBAD/gAf/BAiBACAH/A뉴QAgBACAH/AA/+IgRAiBEA느QAgBACAEAIAf8AAAH/wAA는QAgBAD/gAf/AAgBACAH/A늘QAgB/wAP/gAf8AJ/yAH/A능QAgBAD/gAf/AAfxASAj+A니gFAKAUAoBQCgFAKAX8gBA님gFAKAUAoBfyAA/5ASAn/A다/lAKAUAoBQDgFAKAX8gBA단/FAKAUA4BfiAEgJACAH/A달/FAKAcAvxAAf8AJ/yAH/A당/FAKAcAoBfiAAfxASAj+A대/VAqBUCoFQOgVAqBX6gFA더/lAKAUAoPQCgFAKAX8gBA덕/FAKD0AoBfiAA/4AQAgBA던/FAKAUHoBfiAEgJACAH/A덜/FAKD0AvxAAf8AJ/yAH/A덩/FAKD0AoBfiAAfxASAj+A데+VAqBUCo9QKgVAqBXygFA덴+VAqPUCoFfKAUgpACAH/A도f8gBACAEAIAf8CAEH/wAA독f8gBAD/gQf/AA/4AQAgBA돈f8gBAD/gQf/AAgBACAH/A돌f8gB/wIP/gAf8AJ/yAH/A동f8gBAD/gQf/AAfxASAj+A됐/VAqB36hFfqAAIgRBVERA되/lAKAUAoBfyEEIIQX+gBA됩fkgJAT8ghf6AAgJ/yAn/A두f8gBACAH/AA/+CAEAIAQA둠f8gBAD/gAf/BA/5ASAn/A드f8gBACAEAIAf8AAAH/wAA든f8gBAD/gAf/AAgBACAH/A들f8gB/wAP/gAf8AJ/yAH/A디/lAKAUAoBQCgFAKAX8gBA따/lIKQUgpBSDkFIKQX8gBA때/VIqRUipFSOkVIqRX6gFA떡/lIKT0gpBfyAA/4AQAgBA떨/lIKT0gv5AAf8AJ/yAH/A뗄/VIqXUiv1AAf8AJ/yAH/A똑f8iBED/gQf/AA/4AQAgBA뜨f8iBECIEQIgf8AAAH/wAA띔/lIKQX8gBf6AA/5ASAn/A라/ECIEQIvxQDgFAKAX8gBA란/ECL8UA4BfyAEgJACAH/A람/ECL8cAoBfyAA/5ASAn/A랍/ECL8cAoBfyAAgJ/yAn/A랐/ECL8cAoBfyAEIgRBVERA랑/ECL8cAoBfyAAfxASAj+A래/UCoFQKv1QOgVAqBX6gFA러/ECIEQIv3QCgFAKAX8gBA런/ECL8UDoBfyAEgJACAH/A럼/ECL90AoBfyAA/5ASAn/A레+UEoJQSvlQ6gVAqBXygFA려/ECIEQLvxQCgdAKAX8gBA력/EC78UDoBfyAA/4AQAgBA렸/EC78UDoBfyAEIgRBVERA로f8AIAT/kAIAf8CAEH/wAA론f8AJ/yAH/Ag/+ABACAH/A료f8AIAT/kAIAf8IgRH/wAA루f8AJ/yAH/AA/+CAEAIAQA룬f8AJ/yAH/AA/+CBECAH/A룰f8AJ/yAP/ggf8AJ/yAH/A르f8AIAT/kAIAf8AAAH/wAA른f8AJ/yAH/AA/+ABACAH/A를f8AJ/yAP/gAf8AJ/yAH/A름f8AJ/yAH/AA/+AB/yAn/A리/ECIEQIvxQCgFAKAX8gBA린/ECL8UAoBfyAEgJACAH/A릴/ECL8UAv5AAf8AJ/yAH/A림/ECL8UAoBfyAA/5ASAn/A립/ECL8UAoBfyAAgJ/yAn/A릿/ECL8UAoBfyAECIEA2GDA마/lBKCUEoJQTglBKCX8gBA막/FCKEcIoRfiAA/4AQAgBA만/FCKEUI4RfiAEgJACAH/A많/FCKEcIoRfiAQj5DiInuA말/FCKEcIvxAAf8AJ/yAH/A맙/FCKEcIoRfiAAgJ/yAn/A망/FCKEcIoRfiAAfxASAj+A맡/FCKEcIvxAAf8gB/yAH/A매/VCqFUKoVQuhVCqFX6gFA먹/FCKF0IoRfiAA/4AQAgBA먼/FCKEULoRfiAEgJACAH/A멀/FCKF0IvxAAf8AJ/yAH/A메+VEqJUSo9RKiVEqJXygFA면/FCKF0IoXfiAEgJACAH/A모f8gJASAkBICf8CAEH/wAA목f8gJAT/gQf/AA/4AQAgBA몸f8gJAT/gQf/AA/5ASAn/A못f8gJAT/gQf/AACAEA2GDA몽f8gJAT/gQf/AAfxASAj+A무f8gJASAn/AA/+CAEAIAQA물f8gJ/wAP/ggf8AJ/yAH/A뭄f8gJAT/gAf/BA/5ASAn/A뭐fkhJCSEn5AC/0IITwghBA미/lBKCUEoJQSglBKCX8gBA민/FCKEUIoRfiAEgJACAH/A밀/FCKEUIvxAAf8AJ/yAH/A바glBKCUEv5QTglBKCX8gBA박hFCL8cIoRfiAA/4AQAgBA밖hFCL8cIoRfiAA/4EQIgRA반hFCL8UI4RfiAEgJACAH/A받hFCL8cIoRfiAA/5ACAH/A발hF+KEcIvxAAf8AJ/yAH/A밤hFCL8cIoRfiAA/5ASAn/A밥hFCL8cIoRfiAAgJ/yAn/A방hFCL8cIoRfiAAfxASAj+A배hVCqFUKv1QuhVCqFX6gFA밴hVCr9ULoVfqAUgpACAH/A밸hV+qF0Kv1AAf8AJ/yAH/A뱃hVCr9ULoVfqAUCoEA2GDA버glBKCUEv/QSglBKCX8gBA번hFCL8ULoRfiAEgJACAH/A벌hF+KF0IvxAAf8AJ/yAH/A법hFCL90IoRfiAAgJ/yAn/A베iVEqJUSv9RKiVEqJXygFA벨iV8qPUSvlAAf8AJ/yAH/A벼glBKCUHv5QSg9BKCX8gBA벽hFC78ULoRfiAA/4AQAgBA병hFC78ULoRfiAAfxASAj+A보QEgJ/yAkBICf8CAEH/wAA복QE/5AT/gQf/AA/4AQAgBA본QE/5AT/gQf/AAgBACAH/A볼QE/5AT/gQf/f8AJ/yAH/A봬hVCr9UKoVfuEUIoRX6gFA부QE/5ASAn/AA/+CAEAIAQA북QE/5AT/gAf/BA/4AQAgBA분QE/5AT/gAf/BAiBACAH/A불QE/5AT/v/ggf8AJ/yAH/A브QEgJ/yAkBICf8AAAH/wAA비glBKCUEv5QSglBKCX8gBA빔hFCL8UIoRfiAA/5ASAn/A빛hFCL8UIoRfiAECB/w2GDA빠qlVKqVUu5VTqlVKqXcgBA빨ql3KqdUu5AAf8AJ/yAH/A빼qVUqpVSvlVOqVUqpXygFA쁘SklJKT3kpJSe8AAAH/wAA쁜Sk95KT3gAf/AAgBACAH/A사EEIIQQghBFDKEiJEUEgBA산EEIIQRQ0RQSAEgJACAH/A살EEIIoaIoJAAf8AJ/yAH/A삼EEIIQZQkRQSAA/5ASAn/A삽EEIIQZQkRQSAAgJ/yAn/A상EEIIQZQkRQSAAfxASAj+A새EUIoRQihFFOKUipFUGgFA생EUIoRxSkVQaAAfxASAj+A서EEIIQQghHFCKEiJEUEgBA석EEIIRxQkRQSAA/4AQAgBA선EEIIRxQkRQSAEgJACAH/A설EEIIpyIoJAAf8AJ/yAH/A성EEIIRxQkRQSAAfxASAj+A세EUIoRQihdFKKUipFUGgFA셀EUIorSKoNAAf8AJ/yAH/A션EEIIRxQkXQSAEgJACAH/A소BACAEAUBEEERECAEH/wAA속BACAbDJgQf/AA/4AQAgBA손BACAbDJgQf/AAgBACAH/A솜BACAbDJgQf/AA/5ASAn/A송BACAbDJgQf/AAfxASAj+A수BACAbDBgAf/BACAEAIAQA순BACAbDBgAf/BAiBACAH/A숨BACAbDBgAf/BA/5ASAn/A쉬EEIIoSIoJAC/0IIQQghBA쉰EEIIoWMgBf6EEoJACAH/A스BACAEAUBEEEQEAAAH/wAA슬BANhgwAP/gAf8AJ/yAH/A습BACAbDBgAf/AAgJ/yAn/A시EEIIQQghBFCKEiJEUEgBA식EEIIQRQkRQSAA/4AQAgBA신EEIIQRQkRQSAEgJACAH/A실EEIIoSIoJAAf8AJ/yAH/A심EEIIQRQkRQSAA/5ASAn/A싱EEIIQRQkRQSAAfxASAj+A싶EEIIQRQkRQSAA/4RAiH/A싸KEUIoRQihKjVEqKSUkgBA쌌KEUIoaolRSSAEIgRBVERA써KEUIoRQinKiVEqKSUkgBA쓰EQIgRBVCqIiREAAAH/wAA씀EQIgqiIgAf/AA/5ASAn/A씹KEUIoSolRSSAAgJ/yAn/A아OEiKCUEoJQTglBJERwgBA안OEiKCUE0RHCAEgJACAH/A앉OEiKCcEkRHCAAj5BCFHxA않OEiKCcEkRHCAQj5DiInuA알OEiKCcEkRHCf8AJ/yAH/A았OEiKCcEkRHCAEIgRBVERA야OEiKCUE4JQSglBNERwgBA약OEiOCUE0RHCAA/4AQAgBA얇OEiOCUE0RHCekFJ7yEnvA양OEiOCUE0RHCAAfxASAj+A얘MUkqFULoVQqhVC5JRigFA어OEiKCUEoPQSglBJERwgBA억OEiKD0EkRHCAA/4AQAgBA언OEiKCUHkRHCAEgJACAH/A엄OEiKD0EkRHCAA/5ASAn/A업OEiKD0EkRHCAAgJ/yAn/A없OEiKD0EkRHCAEkh5CVHxA었OEiKD0EkRHCAEIgRBVERA엉OEiKD0EkRHCAAfxASAj+A에MUkqFUKodQqhVCpJRigFA엑MUkqHUKklGKAA/4AQAgBA엔MUkqHUKklGKAUgpACAH/A엘MUkqHUKklGKf8AJ/yAH/A연OEiKD0EkXHCAEgJACAH/A열OEi6CUHkRHCf8AJ/yAH/A영OEi6CUHkRHCAAfxASAj+A예MUkqFUOoVQqh1CpJRigFA오HwQRASAkBEEHwCAEH/wAA온P4gJAR/AQf/AAgBACAH/A올P4gI/gIP/gAf8AJ/yAH/A옷P4gJAR/AQf/AACAEA2GDA와OEiKCUEkRHDAEIIQX+gBA완PEhJCR4whf6AEgJACAH/A왔PEhJCZ4ghf6AEIgRBVERA왕PEhJCZ4ghf6AAfxASAj+A왜OUiqDUGkVHOAUIoRX+gFA외OEiKCUEkRHCAEIIQX+gBA요HwQRASAkBEEHwIgRH/wAA욕P4gJAR/BEf/AA/4AQAgBA용P4gJAR/BEf/AAfxASAj+A우P4gJAR/AAf/BACAEAIAQA운P4gJAR/AAf/BAiBACAH/A울P4gI/gAP/ggf8AJ/yAH/A움P4gJAR/AAf/BA/5ASAn/A워PEhJCSEjxAC/0IITwghBA월PEhI8X+hHCCf8AJ/yAH/A웨eVCqFUKnlAK/UQonRCiFA위PEhJCSEjxAC/0EIIQQghA윈PEhJCR4gBf6CEkJACAH/A유P4gJAR/AAf/EQIgRAiBEA으HwQRASAkBEEHwAAAH/wAA은P4gJAR/AAf/AAgBACAH/A을P4gI/gAP/gAf8AJ/yAH/A음P4gJAR/AAf/AA/5ASAn/A의OEiKCUEkRHCAEAL/QAgBA이OEiKCUEoJQSglBJERwgBA인OEiKCUEkRHCAEgJACAH/A일OEiKCUEkRHCf8AJ/yAH/A읽OEiKCUEkRHCe8EJ4SAnhA임OEiKCUEkRHCAA/5ASAn/A입OEiKCUEkRHCAAgJ/yAn/A있OEiKCUEkRHCAEIgRBVERA자/kIIQQgihFDKEiJEUEgBA작/kIIQZQkRQSAA/4AQAgBA잔/kIIQRQ0RQSAEgJACAH/A잘/kIIoaIoJAAf8AJ/yAH/A잤/kIIQZQkRQSAEIgRBVERA장/kIIQZQkRQSAAfxASAj+A재/0IoRQiilFOKUipFUGgFA저/kIIQQginFCKEiJEUEgBA전/kIIRxQkRQSAEgJACAH/A절/kIIpyIoJAAf8AJ/yAH/A점/kIIRxQkRQSAA/5ASAn/A정/kIIRxQkRQSAAfxASAj+A제+UQohRCldKKUVEqJUSgFA져/kIIQQjihFCKciJEUEgBA졌/kI4QRTkRQSAEIgRBVERA조f8CAEAUBEMGBACAEH/wAA존f8CAbDBgQf/AAgBACAH/A졸f8FBxwIP/gAf8AJ/yAH/A좀f8CAbDBgQf/AA/5ASAn/A종f8CAbDBgQf/AAfxASAj+A좋f8CAbDBgQf/BA/4fBBB8A죠f8CAEAUBEMGEQIgRH/wAA주f8CAEA2GDAA/+CAEAIAQA준f8CAbDBgAf/BAiBACAH/A줄f8FBxwAP/ggf8AJ/yAH/A중f8CAbDBgAf/BAfxASAj+A줘/kIIQRQsZAC/0IITwghBA즈f8CAEAUBEMGAAAAAH/wAA지/kIIQQgihFCKEiJEUEgBA직/kIIQRQkRQSAA/4AQAgBA진/kIIQRQkRQSAEgJACAH/A짐/kIIQRQkRQSAA/5ASAn/A집/kIIQRQkRQSAAgJ/yAn/A짜/kUIoRQihKjVEqKSUkgBA짝/kUIoaolRSSAA/4AQAgBA째/0UopRSilKuVUqqTUmgFA차OEAL+QghBCDKEUJEUEgBA착OEAL+QgyhYyAA/4AQAgBA참OEAL+QgyhYyAA/5ASAn/A찼OEAL+QgyhYyAEIgRBVERA창OEAL+QgyhYyAAfxASAj+A찾OEAL+QgyhYyAA/4EA2GDA책OUAr/QjilY6AA/4AQAgBA처OEAL+QghBCOKEUJEUEgBA척OEAL+QjihYyAA/4AQAgBA천OEAL+QjihYyAEgJACAH/A철OEAL+QjihYyf8AJ/yAH/A첫OEAL+QjihYyAECIEA2GDA청OEAL+QjihYyAAfxASAj+A체cUAr5RCiFE6UUoqJUSgFA쳐OEAL+QjhBCCKcUJEUEgBA쳤OEAL+wgijYyAEIgRBVERA초HwAB/wIAoCIYMCAEH/wAA최OEAL+QgihIigkIIQX+gBA추HwAB/wIBsMGAB/8EAIAQA출BA/4KDjv/ggf8AJ/yAH/A충HwAB/wUHHAA/+CA/iAj+A취OEAL+QgihYyAF/oQQghBA치OEAL+QghBCCKEUJEUEgBA칙OEAL+QgihYyAA/4AQAgBA칠OEAL+RQsZAAf8AJ/yAH/A침OEAL+QgihYyAA/5ASAn/A칭OEAL+QgihYyAAfxASAj+A카/ECIEQIvxBDCEIIgWAgBA칼/ECL8YQhBcCf8AJ/yAH/A캐/UCoFQKv1BOCUIohWCgFA캬/ECIEQI/xBCCEIMgWAgBA커/ECIEQIv3BCCEIIgWAgBA컴/ECL9wQhBcCAA/5ASAn/A컵/ECL9wQhBcCAAgJ/yAn/A케+UEoJQSv9BKEUIohWCgFA켜/ECIEQLvxBCCcIIgWAgBA코f8AIAQAn/ACBECIEn/wAA콕f8AJ/wIgRf/AA/4AQAgBA콜f8AJ/wIv/gAf8AJ/yAH/A쿄f8AIAQAn/ACEkJISn/wAA쿠f8AIAT/gBAE/+CAEAIAQA크f8AIAQAn/ACAEAQAH/wAA키/ECIEQIvxBCCEIIgWAgBA타/lAKAUAv5QDgFAKAX8gBA탁/FAL8cAoBfiAA/4AQAgBA탄/FAL8UA4BfiAEgJACAH/A탈/FAL8cAvxAAf8AJ/yAH/A탕/FAL8cAoBfiAAfxASAj+A태/VAqBUCv1QOgVAqBX6gFA터/FAKAUAv3QCgFAKAX4gBA테+VAqBUCvlQ6gVAqBXygFA토f8gBAD/kAIAf8CAEH/wAA통f8gB/yAH/Ag/+AA/iAj+A퇴/lAKAX8oBQC/kIIQX+gBA투f8gB/yAH/AA/+CAEAIAQA트f8gBAD/kAIAf8AAAH/wAA튼f8gB/yAH/AA/+ABACAH/A틀f8gB/yAP/gAf8AJ/yAH/A티/lAKAUAv5QCgFAKAX8gBA팅/FAL8UAoBfiAAfxASAj+A파/kiJESIkRIjREiJEX8gBA팔/0SIkZIv9AAf8AJ/yAH/A퍼/kiJESIkXIiREiJEX8gBA페/UkpJSSktJKSUkpJX6gFA편/kkJJyQknfyAEgJACAH/A포f8IgRAiBECIf8CAEH/wAA폴f8Ih/wIP/gAf8AJ/yAH/A표f8IgRAiBECIf8IgRH/wAA푸f8IgRAiH/AA/+CAEAIAQA퓨f8IgRAiH/AA/+IgRAiBEA프f8IgRAiBECIf8AAAH/wAA피/kiJESIkRIiREiJEX8gBA핀/0SIkRIiRf6AEgJACAH/A필/0SIkRIv9AAf8AJ/yAH/A하PEAL/QAjxITQkhJCR4gBA한EF/o8SE0JHiAEgJACAH/A할EF/o8aEjxAAf8AJ/yAH/A함EF/o8aEkJHiAA/5ASAn/A합EF/o8aEkJHiAAgJ/yAn/A항EF/o8aEkJHiAAfxASAj+A해OUAr/QCjlIuRUipFRygFA핼IV/p50KnlAAf8AJ/yAH/A햇IV/p5ULoVPKAUCoEA2GDA했IV/p50KoVPKAAIgRBVERA행IV/p50KoVPKAAfxASAj+A헌IF/J4ULoRPCAEgJACAH/A험IF/J4ULoRPCAA/5ASAn/A헝IF/J4ULoRPCAAfxASAj+A헤cUAr9QCnFR6iVEqJTigFA헬IV+pxUeolOKf8AJ/yAH/A현IF/J50IoXPCAEgJACAH/A혈IF/J50IoXPCf8AJ/yAH/A호HwAD/4AD+ICQEfwEH/wAA혹BB/9AR/AQf/AA/4AQAgBA혼BB/9AR/AQf/AAgBACAH/A화PEAL/QAjxITQkeIQX+gBA확EF/pCZ4hBf6AA/4AQAgBA회PEAL/QAjxISQkeIQX+gBA획EF/o8SEjxCC/0AB/wAgBA효HwAD/4AD+ICQEfwRH/wAA후BB/8AB/EBH8AB/8EAIAQA휴BB/8AB/EBH8AB/8RAiBEA흐HwAD/4AD+ICQEfwAH/wAA흡BB/9AR/AAf/AAgJ/yAn/A희PEAL/QAjxISQkeIAX+gBA히PEAL/QAjxISQkhJCR4gBA힘EF/o8SEkJHiAA/5ASAn/A", i = 0; i < s.length; i += 22) { const bits = [...s.slice(i + 1, i + 22)].map(c => SIX.indexOf(c).toString(2).padStart(6, "0")).join(""); GLYPHS[s[i]] = [12, [...Array.from({ length: 11 }, (_, r) => parseInt(bits.slice(r * 11, r * 11 + 11), 2) * 2), 0, 0]]; }
const letters = t => [...t].map(c => GLYPHS[c] || GLYPHS[" "]);
const lettersWide = t => letters(t).reduce((n, g) => n + g[0], 0) - 1;
const { picture, front, places, GROUND } = (() => {
const shade = (c, x, y, w, h, colorAt, samples = 12000) => {
const step = Math.max(Math.sqrt(w * h / samples), 0.5), cols = Math.ceil(w / step) + 4, rows = Math.ceil(h / step) + 4;
const left = x - 2 * step, top = y - 2 * step, hex = Array.from({ length: 256 }, (_, n) => (n + 256).toString(16).slice(1));
const part = v => hex[v > 0 ? v < 1 ? v * 255 + 0.5 | 0 : 255 : 0];
const m = c.getTransform(), zoom = Math.hypot(m.c, m.d);
c.layer({ filter: "blur(" + step * 0.45 * zoom + "px)" }, () => {
for (let j = 0; j < rows; j++) {
const row = [];
for (let i = 0; i <= cols; i++) {
const p = colorAt(left + i * step, top + (j + 0.5) * step);
row.push("#" + part(p[0]) + part(p[1]) + part(p[2]));
}
for (let from = 0; from < cols; from += 63) {
const n = Math.min(63, cols - from), start = left + from * step, g = c.createLinearGradient(start, 0, start + n * step, 0);
for (let i = 0; i <= n; i++) g.addColorStop(i / n, row[from + i]);
c.fillStyle = g;
c.fillRect(start, top + j * step, n * step + 1, step + 1);
}
}
});
};
const front = () => {}, places = () => [];
const art = (() => {
const EPAL=['#fbfdfe', '#91b0d1', '#e3b775', '#887044', '#195fbf', '#104595', '#082d74', '#041e57', '#02113d', '#010623', '#3b4519'];
const ERLE='h2g2h3g4h3g2h7g38hgh10i48hi25h7g9h14g2fh8g2hg12f10gf23e5f2g3h17i8h2i2h34i18h7g3f8g3h11f58e3f3g2fg3f10gh65i12h2g2f2ef4h3g7f3g21h3g11f7e4b4a2b4e8b4a6b2ef2efg3h2g10hihih4g6f22g4hg3h17gf4g14f4g5h19g5f4e7baba11ba25be3fg3f2e26b2e16babe2fg4h12gf10g8f7gf5g3h11g3f4e3be2b3eb2a9b4a24be2f5g4f2e2aba2b3e5f3e8f11e3f2eb6e2f5g6f4e13f8ef4e3f5h10g2fe3b7eb6eb2a5e3ba25be2f4g7f2eb2e24bef2e6f2e5ba2b4e10f2e19f6ef6gh9g3fe3b5ab3e2baeb2ab5efe2f2e5a19bef2g2h4g5f2e21a2be4fe3fe3ba12be6fe3feb3febf2e11f8e2f3g2h6g3f3e2ba5b3abebaba2ea2ba4ef2g2f2e3a16be2f2g11f3e19babefe3baef2eba19ba3bgf4b2defgf4e6f3e10b6e4f4e5be2a7beb2abeba8b2ef2e3b2a15ef7g9f2e5b2e11b2e5ba2ba28ba10b4gfe2fef3ebe6ba13ba17ebaba2bea2beba4bf3e3b2a12be2fef4gh2g6f4b4dkb4e6b2eb2a3ba2ba55b3e2b2a9ba10ba19e4ba4be4ba9be3fe6f2gh3gfe5b3k6d2b2efkeb2a10ba53eba2e2b4ab2a2db2a10b3a17be2b2a4b2e5a6e2f4e3b3de2fg5fe3gdbk2ifk5gf2bdkdb2d2b6a25b2a29e7fdbd3aba2bab2d2b2a3ba2b2aba9be2b2e2be2ba2be2f4ea4ef2g3fe2f3efe4f3e4d3k2f2k7d4k2d4bdkdb2a8b12a3bdb3aba25be7dkd2kbadb3a3bd2bd2k3d2k2db3a5e8a3be4fg5ebabfg4f7gf2e8gb2k4efk2hkjk11dbd5ba2b6d8b9db7a10e2b2ab3efgfge7fbfkde3ghgfb5d3k4dk2d3ba3be8abd2efb2efg3h2gf2g4f4g3f2e2fe2fe4fkh2k3fefk16d2kd2b4d3b2d3kdk8dbabdb11e2beb2e3b2fhgfh6gfe6f2efghih3gfgdb4k2d2k3d3kd3b2fe7dk4dcfefgh3g6f2g5fe3f2e2k2e5f2k2fefk17d4kd3b3d5k3dk6db3a8b3e9bacgh2gfh8gfe3f3hi2h5g2fg2dkjkd5k11dbdfefk9fe2fgh2g4f2g6f4gf2gfkfe4kgfef2k15d8k2dc2d8kdk6dbd9b2de10ad2hig3h2g5f3ghi2j2i3h7gf3dk2dbd2cdcdk5j2k5fhk6jk4e2fh5g6h3g2hfe2k2ek2fefk24d3kd9k4dk2d2bdk15dbd2kfefe4bfhjhi2hg3fh2i3j10i2h5g2f2kd2k2bd3cd3k4jk9j4ikjg2e3g2i2h5g2h4ijgfe3fkg2k26d13kd3bd4cdk6dk12g2e6fhj3hij2ih2j16i2h5g2f2hk5d7k4j4k4j3khfe2fk2fef3hi4h2g2h2i2j2gfe3fgk23d19cac2dc2d4k2d5k10fgef5ij5ij22i5hg3f2jkdk3d7k4j3k9hef5e4hi4h2g3hi7hf2k22d22c3dc2d11kd2k6fef2hg3j7ij23i4h2g3fk5d9k4jkj2k6gkgfe5fgiji3h2g5hihi2ji3egk6fhk7efgfk3d2fec3dc3d10cd5c8d6k5gfef4ij9ij21i4h3g4k2d14k2jk8e2fefh2ihfgij3ih3gfg3hi2jig2k6fhfgkefk5f6gk3e2c3dc3d20c4d5k4h3gfkghj11ij21i5h3g3k2d13kd2kdk5ge2fhij5ih2j3i3gf2gh3ij3hgkd4f5gkf2k2gdgk2dkgkdk2de2c6d4c17d4kd2k4g6fj13ij27i4gk2d6kd5k3dk6geg2ij13i2hf4ghij3ihgd4f2g2f2g3fk2ed3cd8e2c6d2cacdc10dc4d5kf2gkfgf4kgj9ij5ij28i2gd12k11fgi2j13ihg2f2g3hij2hi2fd3f4gde2fg4efd5c2d4f2d3c4dca2c12d2cd3kd3fe2k2fefgkghj7i3j3iji2jihj25ihfd2cd8k10g2i2j9i4h2g6hij3h2i2ged3c5e3ghg2f2g2f2c5dc8d6c9d2cdkdk4d3fe2kfeg2kghj8hij4i3hgj24i5gfdc2d6k10fehj4i2j8ihg4hg2ij3ihi2hfd2c8bef3efg2f3c6dc9d3kdcdc5d4k7d4e4kgh2fhj7hgj6i4j20i8h2gfd4cd3k9fefij4i2j7ihg3h2i2hij3i2hgfd2c11bec4bdbc18d3kdc3d6k11de4fhi2fgj7i2j10i2j19i8h2gfedkd3k3fef2e2g2egjij12ihgh2ij3ij4ihgfec29ebc2dc8d2k2d6kdk12e4gi3g2j20i6j15i7h3fdfk2d4fef3ge2kegj14igh2j9ihgfc24ec7eb3c8d4k19fe3gi3jighij20ihghi2j2ij10ij2i4h4f3k2d2kfgh2g3efefij12ih3ij9igfbc24e2dc5bebefe3dc2d7k16f4gjh2ijifhj24ih2i4j12i3h6fgfkd2kfh2fe2f2gfefij11ih2ij10igec26edc9dg3ed3k21fehi2j3ij2ighj4ij10ij2ij2i3j3ihgij13i3h5g2fk4g2fekgh2g2kgfgij9ihgij5ij3i2gbc26dec9dg3f2k8gf2k7gf2e3g2ij6i3g2i2j3iji2j4ig2hi2h3ij4i3j13i3h4g4hk4f2hkhihih2g2kgh3j6ih2ij6i2h2g2ec26de2c6abgh2g3ek6gf4k6ef2eg2hghj8ihghjij7ijh3i5j2ij20i2h6ghg2h2k6g2f4gh3ihehj4ih3ij6i2g4fc14ac12dedc5fgh4ghf2kd2kg3f3k6ge2fgigkihj7ihghji2j8i3hj28i3h7g2h3g2k4fefgh3ijhfghj3ih3ij8hgigd5c21d3edc3dg2h7gfkd2g6fefk5feghihkghj4ij2ihgij13i2j27i5h6g3h2ihg2k2f2gh2f2gigf3ij4hghij10hfk4d5c6dc2d2c4dk2d3f5ghi3h2igegkdg6f2ekgk4fhihgf2hj4ij2h2ij9i2j10i2jij19i5h5g2h7fkg5kdkf3efhij4ih2ij9iegk6dk2d7k2d4kdk3d2edcbgh2i6gf2kdghg4fgefefk2fghgfe2fgj4ijihjij7hi2hi2j11i2jij14iji3h7g2h7g2hgfgk8fg2hji2jih3i2j5i2gek26d3c3fjih3i4hf4gh4gf2ehe2fe2f5hg2j3ih3ghg3ij4i2jih2j5ij6h2i2j10i7h9g3h5gf2g2k10e3hihi4h4i3h2ijigk26d3cdij2ig2i4hf3gkh3g3fefge4f5ghkij2hi2h2g4h2ihij4ihij11ighi2j6i13h6g2h4g2fg4hk12f2gh2i3hgh3ihgij2ig2khgh2gfk14d2kdc3fj3ihg2h4f2gh7gfhekhe5gkfhjhgjihji2hgi2hih2ghi2ji4j12igij5i14h7g6f3g3fk14efih2i2hg2h2i3j3i6ji2gf2k12d6fhj3i3hg2h2fgh2i4g2ifgkgke4k3hj2gfh3i3ghi3jhg3hi6j13ihi18h8g6f2g4k13jkdegi5hgh4iji3j7ihgfk13d3kghj4i3h2gh2g2i6h2ijfgk2e2gkjk2g2hgfg2hi2hghi2j2hgf2hi5hij13i2ji19h5g7f5k17f2ghi6hi3h4ij4i2hg2k11jkd2kghij4i4hgh2gij2i3jhi4fk2fefk3gfhg3efifg4f2gh2f3gi7j19i16h4g3h5g4fk18d2fgh2ij5i2hgh2i2ji4hfk11d4fhi2j2igh2i2h3ihj4ij2hijijhfk2fegk2egkhjhgfh2k3gf4gf3g2h4ij10hij9i5j2i8h2g3h11dk19d3gij6ih2g2hi2ji2j2igfk9d4kfhi3jhf2h6g2j7hij4gfke6f2gh2ihf2gk4f2ghf4g4hij9ihij9ih2i2j2i7h3g2h9ihifdk16d5kij6ih2g2hi3hij2ihfgk9d3kfhi2hih2fgh5fgj7hj6hfkfdfe2fg2hihgfe2k5hj2hf3gh3j3ijijihi2h2gij8ihgi7h3ih2g3hi3h3i5hek15d6hij6ihg3hi3j5igfk8d3k2gh3ihih2f2gh3gij7ij8hg5fg3fe5fg2ehgfgh2g4hij4igh2ij2i2ghj8i2h2ih10g3h2i3h4i4jgdk14d5khj7ihg2h2i2j6igfk8d2kd2fg2hghi2hgegh3gj8hj7ij2ihi2hf2e10fg2f2g3hihfgh4gfgi3j3h2j4i2ji3hi3h7g5h2i2h6i2j2ifdk11d6khi2j6ihg2h3ij6igfdk6d3kd2fghgfhi2h2fh2ghij5ijihj2i2j2ij2i3j2ife4d3e3kfgijig4h2g6f3ghij7i3hfg3hi3h7g4h9i3j2i2gd3k6d8kh2i2j6ihg3h2ij6ifd14g3fkhi3gfhg2hij6ighj11ij2he2fd5e3df3gihg2hihg2hg3f4gj7i2h4g4hi3h6g4h7i8h2ifd3k5d6k2fgi2j5i2hg2h3ij7fd12kf3d2khji2fgh2ghi2j6h2j11g3e2d8fd3e3fg2hihihfg3f5ij6i2jih2i3h3ghih6g3h5i10h2ij2fc2dk4d6kdfgi3j5ih2g2hij7iedcd9kf2gfd2kijig2hg4hi2j5gij10hfe3fd12fe2fg2fgfgifg5f3j6i11h11g3h5i3h2i4hgij3hc2dk4d5k2dfh2i2j6i2hghij5ihgfecd2c3d4f2g2fd2hjih2ih2g3hi3j3igij6i2j2ifed13cd2fe2gfefg7h2f2ij7ij2i8h7g6h15iji3gc2dkdk2d4k2f2ghij7i2h3ij6g2ihecd2c3d5g4dkhjihi4h2gh2i6hij6i2h2ifd12c2d4fef5gf2h2i2hf2j13ihi5h5g8h4gh10i2higcd2k8fefgh2ij7ih2ghi2j5g2jhfdc4d5fgh2gdgij7ih2gh2i5gij5ij2ihfed12c2d5fihf3gf2hi3gfgj12i3ghi5h5ghg9h13idcd4k6eg3hi3j5i2hg2h2i3j2h2j2ifbc3d5fegi2hf2ij6i2h3gh4i2giji3hij4hed11c3d5ki2gf2g4hi2hfhj13ijih2i5h6g8h5gh6i3d6k5f2h3ihg3hj2i3h2gh2i4h2j3igedc2d4kf2hjihfghj4i6h2gh6ghg4ij5gd11c4d4ki2gf2g4fhig2j18i6h6g6h13i4d7k3f2gh4f2ghgi4h2g2h2i3h3j3igfed6g2fijigfgiji3hij2i3hg2h4f2hgf3gj6fd12cd4khihfefgfhgfh2ghj20i3h7g7h13i2hd6k4egh2i4h2ghi3h2g3h4ghi2j3i2hed5ghgfij2geghi2h2ij3i3h2g2hghghi3h3j3ihgfkd3fe4d7k2hjigf2gf2gfg3j22i2h4ih4g5h14igd6k2fegi2j4i3hi2h3g3h6ij6i2gfefghi2ghj3hfh5ij2i6hg3h5i5j4h2gkh4i2gf2ed4k2hjijigf2gf5ghij3ij16i9h2g3h5g3h7ih2d3kdk2fegij8i4h3g3h5ij9ihgi2hi2hij3hghg2hij4i5hgfh7i4j7ij8igfk5iji2jigf8ghj3i2j3ij15i5h2g3h3i2h2g2h2ih3ighd4kf2efij10i3h3g7hij7i2j4g2h3j3hg4h2ij4i5hg2h9i8j12igf2efi3j3hgfe3k2g2h4ijij18i5hg4h3i2h3gh7fkd4fe3ij12i3h2g4h4i2hj4i3j3ig2ijijihg4h3ij5ih4g9h4ihi6j12gfg2ji3j2i2fe2g4e2f2ghj21i2h3g5h2i5h3g3h2fgd4e2fhj13i4h2g2h8i6j4i2j4ig8hi2j4ih3g11h7i8j6ijigkghi3j2i2gedke3f2gij22i3h3g5h3i5h3g4fkd3e3fij13i4h2g3h6i2hi2j3i3j5igf8ghi2j2ih7gh3g6h7i7ji7g2hi2j5igdfe2f2hj13ij9i4h3g5h3i8h4g2d4e3fij14i3h3g4h5i2ghi5j5ih2ghg6h2i3hge2fg3h8g7h7i6h3i2hfgi3j3ihef6h2j11i6jij2i3h4g6h2i11h2gfbd2fe5fhi6j5i5h4g3h9i5j3i16hgfe3fg2h8g8h12g3h2ihg2i6ge6fjij10i14h3g5h4i4j3i5hgfd2fe4fe2f6gijih2ih2i3h4gf3g3h4gh5i3j3ihg2hi6ji2g2fe3gh2ih10ghg3h4i2hg6h3ih2i4h2ge4fij8i10h2gh3i2h2g6h5i4j6i2h2f2k2e5f3ghg2fg2fg2h2jhi3h4g2f4g4h3g4hij4igfg3h3ij3ijihge2fghi6h12ihi3h4g5h5ih2ige3fij10i3h5ghg2fg3h4g5h4i5j7i3hfebf2g5h5g2f3hi2j2hi3h4g4hg2hi2ji2h2i2j6h2i4hiji2jih4gf2gi2ji5h8i10h4g4h5i3gfgij9iji3h4g5hg3h4i3hihi8j9i4hg2hih3i2h2g5hg2hg2i3j2i2h2g2h2i3j28ig6f2gi4h2ihi13jiji4h3g4h5j10iji5h3g7h5ihi5j8ij3ij9i2h10ghg2hg2f2g3fhih4i6j32i2ji2gf5hi20j4i4h2g6h2i2j7i2h8g7h4i5j21ij4i3h6gf2g2f3g3hgh3i3hi2j38i4h2g3f2ghi27h4g8hi2ji3h2g13h3i7j21i7h3g2fe4fg5hi4j17ij20i2j5i3h8g2h5g4hih9i4hi2h7g3fg7h3g9h4ih5i6j18i8h3gfe2b3e2fghi2j21ig2hi3h2j8hij2i2hg3f2hih3g13feabeb2fgfe2fg2fe2fefb2fg22h19i29h2gf2eba3fefg2h3i7j13ijihi2hg2iji6hfhih2feb2a4b2e4f5ba18ba11b4ef2g8hgh4i2h10i9h7gh5i6h3g4f3eb3a4e2fg2h5i6jij6ihg2hf2gf3e2bef2gf2eb2abea17eba39b2e2f2g3hghf2gh5i2h2ih3i7h2g5f2g4f3e4f3e6ba7e2f3g3h5i8hfb2a89ef3g2e2g2h3ih3ih2i4h2g3f3b2e10ba7b2eb2aba7e8f2g6hg2ea94be6f6g3h4feb2a42e13fefea95e16fe2a53b3e2be3ba98eb5e2a99a99a99a99a99a99a99a99a99a99a90';
const GROUND = "#141a33";
const EARTH = (() => { const o = []; ERLE.replace(/([a-k])(\d*)/g, (_, a, n) => { for (let i = +(n || 1); i--;) o.push(a.charCodeAt(0) - 97); }); return o; })();
const INK = "#141a33";
const CLOTH = {
0: ["base", "#f07fa8", "#5b3f8c", "#6b3a1f", "w"], 1: ["stripe", "#8cc4f2", "#33457f", "#6b3a1f", "w"], 2: ["over", "#f6c945", "#5b8fd0", "#e2b34c", "w"], 3: ["puff", "#dd4a3f", "#2f2f3a", "#2b2632", "w"], 4: ["hood", "#6fcfb0", "#7d8494", "#f39abc", "w"], 5: ["han", "#f39abc", "#c93b45", "#2b2632", "w"], 6: ["pj", "#9a74d6", "#9a74d6", "#6b3a1f", "w"], 7: ["check", "#f28a3a", "#7a4f2e", "#c2452f", "w"],
8: ["base", "#ffffff", "#33457f", "#3a2418", "m"], 9: ["suit", "#5a6379", "#5a6379", "#2b2632", "m"], 10: ["stripe", "#3f9a5b", "#c9ab7c", "#3a2418", "m"], 11: ["over", "#ffffff", "#5b8fd0", "#6b3a1f", "m"], 12: ["puff", "#f6c945", "#2f2f3a", "#2b2632", "m"], 13: ["han", "#8cc4f2", "#e9ebf2", "#2b2632", "m"], 14: ["hood", "#9aa1b0", "#2f2f3a", "#4d74dd", "m"], 15: ["check", "#dd4a3f", "#5b8fd0", "#3a2418", "m"],
};
const PAL={h:'#3a2418',s:'#ffcf9f',e:'#141a33',r:'#e0644f',w:'#ffffff',t:'#e23b3b',p:'#33457f',b:'#9a5a2c',k:'#1b1b22',o:'#ff7a2f',y:'#ffd84a',g:'#f07fa8',q:'#5b3f8c',c:'#f59a8b',v:'#6b3a1f'};
const TOP=['....hhhhhh....','...hhhhhhhh...','...hhhsssss...','...hhsesses...','...hhsssssss..','....sssrrs....','.....ssss.....'];
const BODY=['...wwwwtww....','..wwwwwtwww...','..wwwwwtwww...','..swwwwtwws...','bbbbpppppp....','bbbbpppppp....'];
const MAN={a:[...TOP,...BODY,'bbbbpp..ppp...','...ppp...pp...','...kk....kkk..'],b:[...TOP,...BODY,'bbbb.pppp.....','.....pppp.....','.....kkkkk....'],
swim:[...TOP,'s..wwwtww..s..','.s.wwwtwww.s..','..swwwtwwws...','.oowwoowwoow..','oowwoowwoowwoo','.oowwoowwoow..'],
eat:[...TOP,'...wwwwtww....','..wwwwwtwwwyy.','..wwwwwtwssyy.','..wwwwwtwww...','..pppppppppp..','..ppppppppppkk'],
done:['s..hhhhhh..s..','s.hhhhhhhh.s..','ssshsssss.ss..','.shhsesses.s..','.shhssssssss..','.w..srrrs..w..','.ww..sss..ww..','..wwwwtwwww...','...wwwtwww....','...wwwtwww....','...wwwtwww....','...pppppp.....','...pppppp.....','...pp..pp.....','...pp..pp.....','...kkk.kkk....']};
const FT=['....vvvvvv....','...vvvvvvvv...','..vvvvsssss...','..vvvsesses...','..vvvcsssssc..','..vvvsssrrs...','..vvv.ssss....'];
const FB=['..vvgggwwgg...','..vvggggwggg..','..vgggggwggg..','..sggggggggs..','bbbbqqqqqq....','bbbbqqqqqqq...'];
const WOMAN={a:[...FT,...FB,'bbbbss..sss...','...ss.....ss..','...kk.....kkk.'],b:[...FT,...FB,'bbbb.ssss.....','.....ssss.....','.....kkkkk....'],
swim:[...FT,'s.vvgwwgg..s..','.svvgggwggs...','..sggggwggg...','.oowwoowwoow..','oowwoowwoowwoo','.oowwoowwoow..'],
eat:[...FT,'..vvggwwgg....','..vvgggwgggyy.','..vggggwgssyy.','..gggggwggg...','..qqqqqqqssss.','..qqqqqqqssskk'],
done:['s..vvvvvv..s..','s.vvvvvvvv.s..','ssvvsssss.vss.','.svvsesses.s..','.svvcsssscvs..','.gvvssrrsv.g..','.ggvvssssvgg..','..ggggwwggg...','...gggwggg....','...gggwggg....','...gggwggg....','...qqqqqq.....','..qqqqqqqq....','...ss..ss.....','...ss..ss.....','...kkk.kkk....']};
const CAST={m:MAN,w:WOMAN};
const dim = (c, k) => "#" + [1, 3, 5].map(i => Math.max(0, Math.min(255, Math.round(parseInt(c.substr(i, 2), 16) * k))).toString(16).padStart(2, "0")).join("");
function worker(f, n, acc) {
const [fit, top, bot, hair, who] = CLOTH[n] || CLOTH[0], neck = f === "done" ? 7 : 6;
let g = CAST[who][f].map((row, y) => { const tube = row.includes("o"); return [...row].map((c, x) => {
if (c === ".") return null;
if (c === "h" || c === "v") return hair;
if (tube) return PAL[c];
if ("wgt".includes(c)) {
const lt = top === "#ffffff";
if (fit === "stripe") return (y - neck) % 2 ? top : "#ffffff";
if (fit === "check") return x % 3 === 0 || (y - neck) % 3 === 1 ? dim(top, .78) : top;
if (fit === "puff") return c === "t" || (y - neck) % 2 === 0 ? dim(top, .78) : top;
if (fit === "over") return y >= neck + 2 && x >= 5 && x <= 8 || x === 5 || x === 8 ? bot : top;
if (fit === "han") return c === "t" || who === "w" && c === "w" ? (y - neck < 2 ? "#ffffff" : "#d8344a") : top;
if (fit === "pj") return (x + y * 2) % 5 ? top : "#ffffff";
if (fit === "hood") return c === "t" || who === "w" && c === "w" ? dim(top, .78) : top;
if (who === "m") return c === "t" ? PAL.t : fit === "suit" && (row[x - 1] === "t" || row[x + 1] === "t") ? "#ffffff" : top;
return c === "g" ? top : "#ffffff";
}
if ("pq".includes(c)) return fit === "pj" ? ((x + y * 2) % 5 ? top : "#ffffff") : bot;
if (fit === "han" && who === "w" && c === "s" && y > neck + 5 && f !== "eat") return bot;
return PAL[c];
}); });
const hat = { party: ["......y.......", ".....rrr......", "....yrryr....."], gat: [".....kkkk.....", ".....kkkk.....", "..kkkkkkkkkk.."], santa: ["..ww..........", "..ww.xxxx.....", "...xxxxxxx....", "...wwwwwwww..."] }[acc];
if (hat) g = hat.map(q => [...q].map(k => ({ y: "#ffd84a", r: "#f2568a", k: "#23232b", x: "#d8323c", w: "#ffffff" })[k] || null)).concat(g);
return g;
}
function drawWorker(c, d, x, y, s) {
const g = worker(d.pose, d.look, d.acc), flip = d.flip, by = {}, at = (i, j) => g[j]?.[flip ? 13 - i : i];
for (let j = -1; j <= g.length; j++) for (let i = -1; i <= 14; i++) {
const q = at(i, j) || (at(i - 1, j) || at(i + 1, j) || at(i, j - 1) || at(i, j + 1) ? INK : 0);
if (q) (by[q] ||= new Path2D()).rect(x + (i - 7) * s, y + (j - g.length) * s, s + .15, s + .15);
}
for (const q in by) { c.fillStyle = q; c.fill(by[q]); }
}
const RAD = Math.PI / 180, vec = (la, lo) => [Math.cos(la * RAD) * Math.cos(lo * RAD), Math.cos(la * RAD) * Math.sin(lo * RAD), Math.sin(la * RAD)];
const dot = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2], mix = (a, p, b, q) => a.map((v, i) => v * p + b[i] * q), unit = a => mix(a, 1 / Math.hypot(...a), a, 0), cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
function globe(c, d, cx, cy, r, s, tilt, h) { // orthographic, with the worker's place near the top
const A = vec(37.57, 127), B = vec(d.to[0], d.to[1]), w = Math.acos(dot(A, B)), way = t => mix(A, Math.sin((1 - t) * w) / Math.sin(w), B, Math.sin(t * w) / Math.sin(w));
const P = unit(way(d.p)), T = unit(mix(way(Math.min(1, d.p + .02)), 1, way(Math.min(1, d.p + .02) - .04), -1)), west = d.flip ? -1 : 1, X = unit(mix(mix(T, 1, P, -dot(T, P)), west, P, 0));
const W = cross(X, P), co = Math.cos(tilt), si = Math.sin(tilt), Yv = mix(P, co, W, -si), Zv = mix(P, si, W, co), by = {}, n = Math.ceil(r / s);
const pal = EPAL.map((q, i) => i >= 4 && i <= 9 ? ["#3f8fe0", "#3580d4", "#2b70c6", "#2463b8", "#1f58aa", "#1b4f9d"][i - 4] : i === 10 ? "#4f9a4a" : i === 3 ? "#8fae52" : i === 2 ? "#e8c37a" : i === 1 ? "#cfe4f5" : "#ffffff");
for (let j = -n; j <= n; j++) {
const y = -(j + .5) * s / r, py = cy + j * s; if (y * y >= 1 || py > h) continue;
let run = null, from = 0;
for (let i = -n; i <= n + 1; i++) {
const x = (i + .5) * s / r, q = 1 - x * x - y * y; let k = null;
if (q > 0) {
const z = Math.sqrt(q), v0 = x * X[0] + y * Yv[0] + z * Zv[0], v1 = x * X[1] + y * Yv[1] + z * Zv[1], v2 = x * X[2] + y * Yv[2] + z * Zv[2];
const la = Math.min(89, Math.floor((90 - Math.asin(v2) / RAD) / 2)), lo = Math.floor((Math.atan2(v1, v0) / RAD + 180) / 2) % 180;
const lum = z * .55 + y * .5 + (d.west ? x : -x) * .28 + ((i + j) & 1 ? .05 : -.05);
k = EARTH[la * 180 + lo] + (lum > .52 ? "" : lum > .2 ? "a" : "b");
}
if (k !== run) { if (run !== null) (by[run] ||= new Path2D()).rect(cx + from * s, py, (i - from) * s + .15, s + .15); run = k; from = i; }
}
}
c.fillStyle = "rgba(190,226,255,0.25)"; c.beginPath(); c.arc(cx, cy, r + s * 1.6, 0, 7); c.fill();
for (const k in by) { const b = pal[parseInt(k)], e = k.slice(-1), night = d.night ? .62 : 1; c.fillStyle = dim(b, (e === "a" ? .8 : e === "b" ? .6 : 1) * night); c.fill(by[k]); }
const put = (t, q, m) => { const v = way(t), z = dot(v, Zv); if (z < .02) return; c.fillStyle = q; c.fillRect(cx + Math.round(dot(v, X) * r / s) * s - m, cy - Math.round(dot(v, Yv) * r / s) * s - m, s + 2 * m, s + 2 * m); };
const N = Math.ceil(w * r / s * 1.1);
if (d.mode === "work") for (let i = 0; i <= N; i++) { const t = i / N; if (t <= d.p) put(t, "#ffd84a", s * .25); else if (i % 4 < 2) put(t, "#ffffff", 0); }
return [cx, cy - co * r];
}
const SKY = { night: ["#0d1436", "#1b2657", "#33407c"], morning: ["#2f7fc4", "#69b3e6", "#bfe3f5"], day: ["#1f73b8", "#4ea2d9", "#93cdee"], late: ["#3b3f86", "#a45a86", "#f0935a"], red: ["#4a2a68", "#c04a5c", "#ffb04f"], done: ["#141a44", "#41316f", "#8d4b80"] };
function sky(c, w, h, d, s) {
const [a, b, e] = SKY[d.sky], g = c.createLinearGradient(0, 0, 0, h); g.addColorStop(0, a); g.addColorStop(.55, b); g.addColorStop(1, e); c.fillStyle = g; c.fillRect(-12, 0, w + 24, h);
c.seed(7); const dark = d.sky === "night" || d.sky === "done";
if (dark) for (let i = 0; i < w * h / 1500; i++) { c.fillStyle = i % 5 ? "rgba(255,255,255,0.7)" : "#ffd84a"; const x = Math.round(c.random() * w / s) * s, y = Math.round(c.random() * h * .8 / s) * s; c.fillRect(x, y, s, s); }
else for (const [x, y, k] of [[.52, .1, 1], [.93, .34, .8], [.08, .62, .9]]) { c.fillStyle = "rgba(255,255,255,0.5)"; const u = s * 1.3 * k, X = x * w, Y = y * h; c.fillRect(X, Y, 13 * u, 3 * u); c.fillRect(X + 3 * u, Y - 2 * u, 6 * u, 2 * u); }
}
function sparks(c, w, h, d, x, y, s) { // fireworks after work and on New Year's days, sparks in the last hour
const F = ["#ffd84a", "#ff7a8a", "#7ad7ff", "#8cf29b", "#f79ae0"];
if (d.party) [[.16, .5, 0], [.86, .2, 1], [.92, .62, 2], [.5, .12, 3]].forEach(([a, b, k]) => { for (let r = 1; r < 5; r++) for (let i = 0; i < 8; i++) { const t = i * Math.PI / 4; c.fillStyle = r > 3 ? "#ffffff" : F[(k + (r >> 1)) % 5]; c.fillRect(Math.round((a * w + Math.cos(t) * r * s * 2.1) / s) * s, Math.round((b * h + Math.sin(t) * r * s * 2.1) / s) * s, s, s); } });
if (d.hot) { c.seed(3); for (let i = 0; i < (d.hot > 1 ? 34 : 16); i++) { const t = c.random() * 6.3, r = s * (11 + c.random() * 9); c.fillStyle = d.hot > 1 ? F[i % 2] : i % 3 ? "#ffd84a" : "#ffffff"; c.fillRect(Math.round((x + Math.cos(t) * r) / s) * s, Math.round((y - s * 9 - Math.abs(Math.sin(t)) * r * .9) / s) * s, s, s); }
c.fillStyle = "#ffffff"; for (let i = 0; i < 3; i++) c.fillRect(x + (d.flip ? 1 : -1) * s * 10 - (d.flip ? 0 : s * (8 - i)), y - s * (5 + i * 4), s * (8 - i), s * .8); }
}
const BOX = { work: ["#0b1230", "#ffffff"], before: ["#0b1230", "#ffffff"], rest: ["#157a48", "#ffffff"], done: ["#157a48", "#ffffff"], hot1: ["#ffd84a", INK], hot2: ["#cf2f22", "#ffffff"] };
const boxOf = d => BOX[d.hot ? "hot" + d.hot : d.mode];
function stepped(c, x, y, w, h, s, q) { c.fillStyle = q; c.fillRect(x + s, y, w - 2 * s, h); c.fillRect(x, y + s, w, h - 2 * s); }
const FACE = "ui-rounded, system-ui";
const grid = (t, px, max = 1e9) => { const s = Math.max(1, Math.round(px / 4) / 3), n = lettersWide(t); return n * s <= max ? s : Math.max(max / n, Math.floor(max / n * 3) / 3); };
const wide = (t, px) => lettersWide(t) * grid(t, px);
function words(c, t, x, y, px, wt, q, max, al = "left") {
const s = grid(t, px, max), n = lettersWide(t) * s, p = new Path2D(); let X = al === "right" ? x - n : al === "center" ? x - n / 2 : x;
for (const [w, rows] of letters(t)) { rows.forEach((bits, r) => { for (let i = 0; i < 12; i++) if (bits >> 11 - i & 1) { let k = i; while (k < 12 && bits >> 11 - k & 1) k++; p.rect(X + i * s, y + (r - 11) * s, (k - i) * s + .1, s + .1); i = k; } }); X += w * s; }
c.lettering?.(t, al === 'right' ? x - n : al === 'center' ? x - n / 2 : x, y - 11 * s, n, 12 * s); c.fillStyle = q; c.fill(p);
}
function panel(c, d, x, y, w, cap, big) {
const [bg, ink] = boxOf(d); stepped(c, x + 2, y + 3, w, cap + big + 25, 3, "rgba(10,14,34,0.35)"); stepped(c, x, y, w, cap + big + 25, 3, bg);
words(c, d.largeText && w < 200 ? d.capShort : d.cap, x + 10, y + 8 + cap * .9, cap, 600, ink, w - 20);
if (d.big) words(c, d.big, x + 10, y + cap + big + 14, big, 800, ink, w - 20);
}
function bubble(c, d, x, y, max, px, w) {
const L = d.say.split("\n"), W = Math.min(max, Math.max(...L.map(t => wide(t, px))) + 20), H = L.length * px * 1.3 + 11, X = Math.max(16, Math.min(w - 16 - W, x - W / 2));
stepped(c, X - 2, y - H - 2, W + 4, H + 4, 3, INK); c.fillStyle = INK; c.fillRect(x - 5, y, 10, 6); stepped(c, X, y - H, W, H, 2, "#ffffff"); c.fillStyle = "#ffffff"; c.fillRect(x - 3, y - 1, 6, 5);
L.forEach((t, i) => words(c, t, X + W / 2, y - H + 5 + px * (1 + i * 1.3), px, 600, INK, W - 14, "center"));
}
function road(c, d, x, y, w, px) { // Seoul to today's city
c.fillStyle = "rgba(11,18,48,0.86)"; c.fillRect(-12, y - 14, w + 2 * x + 24, 200);
words(c, d.from, x, y + px, px, 700, "#ffffff", w * .28); words(c, d.city, x + w, y + px, px, 700, "#ffd84a", w * .34, "right");
const X = x + w * .3, W = w * .34, n = 14; for (let i = 0; i < n; i++) { c.fillStyle = i < Math.round(d.p * n) ? "#ffd84a" : "#46528a"; c.fillRect(X + i * W / n, y + px * .5, W / n - 2, 6); }
words(c, d.next, x, y + px * 2.55, px, 500, "#dbe3ff", w);
}
function small(c, w, h, d) {
sky(c, w, h, d, 2.5); const [x, y] = globe(c, d, w / 2, 202, 84, 2.5, .5, h), fy = y + 5; sparks(c, w, h, d, x, fy, 2.5);
drawWorker(c, d, x, fy, 2.4); panel(c, d, 14, 13, w - 28, 13, 28);
}
function medium(c, w, h, d) {
const L = d.largeText, lx = L ? 18 : 16, pw = L ? 190 : 140, gx = L ? 278 : 252;
sky(c, w, h, d, 2.5); const [x, y] = globe(c, d, gx, L ? 218 : 222, 104, 2.5, .5, h), fy = y + 6; sparks(c, w, h, d, x, fy, 2.5); drawWorker(c, d, x, fy, 2.4);
panel(c, d, lx, 14, pw, L ? 24 : 13, L ? 32 : 32);
if (!L) bubble(c, d, x, d.acc === "none" ? 70 : 65, 166, 13, w);
const q = (t, yy, col) => { const px = L ? 24 : 13; const W = Math.min(pw, wide(t, px) + 16); stepped(c, lx, yy - px - 3, W, px + 11, 3, "#0b1230"); words(c, t, lx + 8, yy, px, 700, col, W - 16); };
if (L) q(d.short, 142, "#ffffff"); else { q(d.place, 111, "#ffffff"); q(d.next, 139, "#ffd84a"); }
}
function large(c, w, h, d) {
sky(c, w, h, d, 3); const [x, y] = globe(c, d, w / 2 + 8, 412, 196, 3, .52, h), fy = y + 8; sparks(c, w, h, d, x, fy, 3); drawWorker(c, d, x, fy, 4);
panel(c, d, 18, 18, 190, 15, 42); bubble(c, d, x, d.acc === "none" ? 166 : 160, w - 40, 15, w); road(c, d, 20, h - 52, w - 40, 14);
}
function tall(c, w, h, d) {
const L = d.largeText; sky(c, w, h, d, 3); const [x, y] = globe(c, d, w / 2 + 8, 560, 250, 3.4, .5, h), fy = y + 9; sparks(c, w, h, d, x, fy, 3.4); drawWorker(c, d, x, fy, L ? 5 : 5.6);
panel(c, d, 20, 20, L ? 250 : 220, L ? 24 : 17, 48); bubble(c, d, x, L ? 218 : 208, w - 36, L ? 24 : 18, w); road(c, d, 20, h - (L ? 82 : 58), w - 40, L ? 24 : 15);
}
function places(frame, d) {
const ink = boxOf(d)[1], B = { small: [24, 31, 114, 38, 40, 86, 82, 62], medium: d.largeText ? [28, 44, 170, 40, 236, 60, 84, 76] : [26, 33, 120, 42, 208, 78, 90, 70], large: [28, 40, 170, 52, 118, 166, 124, 100], tall: d.largeText ? [30, 52, 230, 58, 110, 222, 140, 130] : [30, 43, 200, 58, 110, 214, 140, 130] }[frame];
return [{ name: "timer", index: 0, x: B[0], y: B[1], w: B[2], h: B[3], color: ink }, { name: "dress", index: 0, x: B[4], y: B[5], w: B[6], h: B[7] }];
}
;pixels = worker; return { GROUND, small, medium, large, tall, front, places };
})();
const fit = (w, h) => {
const [name, W, H] = w > 1.5 * h ? ["medium", 342, 162] : h > 1.3 * w ? ["tall", 342, 554] : w < 250 ? ["small", 162, 162] : ["large", 342, 358];
const k = Math.min(w / W, h / H);
return { name, W, H, k, left: (w - W * k) / 2, top: (h - H * k) / 2 };
};
return {
GROUND: art.GROUND,
picture(c, w, h, d) {
const { name, W, H, k, left, top } = fit(w, h);
c.fillStyle = art.GROUND;
c.fillRect(0, 0, w, h);
c.transform(k, 0, 0, k, left, top);
art[name](c, W, H, d);
},
front(c, w, h, d) {
const { name, k, left, top } = fit(w, h);
c.transform(k, 0, 0, k, left, top);
art.front(c, name, d);
},
places(ctx, d) {
const { name, k, left, top } = fit(ctx.width, ctx.height);
return art.places(name, d).map(({ x, y, w, h, ...rest }) => ({ ...rest, offset: { x: left + x * k, y: top + y * k }, width: w * k, height: h * k }));
},
};
})();
let YEAR = 2027;
const NY={n:'새해 첫날',off:1,acc:'party',L:['새해 복 많이 받고\n칼퇴 많이 하세요','작심삼일 1일차','올해 목표: 건강, 칼퇴,\n그리고 칼퇴','떡국 먹고\n나이도 먹었다','새해 첫날부터\n걷는 사람 나야 나'],end:['새해 첫 퇴근!','올해도 칼퇴 가보자고']};
const SEOL={n:'설 연휴',off:1,acc:'gat',L:['세뱃돈 받던 시절이\n그립다','전 부치다 도망쳤다','결혼은 언제 하니 피해서\n걷는 중','새해 복 두 번 받기'],end:['연휴 만세']};
const CHU={n:'추석 연휴',off:1,acc:'gat',L:['더도 말고 덜도 말고\n오늘만 같아라','송편 먹고 걷는 중\n(칼로리 소모)','달이 월급처럼\n꽉 찼다','보름달아 칼퇴하게 해줘'],end:['연휴 만세']};
const SUB=n=>({n:n+' 대체공휴일',off:1,L:['대체공휴일 만든 분\n복 받으세요','월요일인데 안 바쁘다\n이게 행복이지','일요일이 두 번 온 기분'],end:['내일은 진짜 출근...']});
const DAY={
'12-31':{n:'올해 마지막 날',acc:'party',cap:()=>'올해 마지막 퇴근까지',L:[()=>`${YEAR}년의\n마지막 퇴근길`,'내년에 봬요\n(진짜 내년임)','이 일은 내년의 나에게\n맡기겠습니다','일 년 동안\n고생했다 나 자신','제야의 종보다\n퇴근 종이 먼저다','올해 안에 드린다고 했죠\n아직 올해입니다','새해 목표: 칼퇴','남은 연차가\n나를 보고 운다'],end:[()=>`${YEAR}년 퇴근!!`,'올해도 무사히 퇴근','내년에 만나요~']},
'1-1':NY,'2027-2-6':SEOL,'2027-2-7':SEOL,'2027-2-8':SEOL,'2027-2-9':{...SEOL,n:'설 대체공휴일'},
'2-14':{n:'밸런타인데이',L:['초콜릿은 내가 나한테\n주는 거지','사랑보다 퇴근']},
'3-1':{n:'삼일절',off:1,L:['대한독립 만세!','태극기 달고 나왔다'],end:['만세!']},
'3-14':{n:'화이트데이',L:['사탕 말고 연차 주세요']},
'4-1':{n:'만우절',L:['저 오늘 야근하고 싶어요\n(만우절)','퇴사합니다!\n...만우절이에요','회의 취소됐대요\n(만우절)','월급 두 배래\n(만우절)']},
'5-1':{n:'노동절',off:1,L:['오늘은 노동자의 날\n그래서 논다','일 안 하는 게\n오늘의 일'],end:['잘 쉬었다!']},
'2027-5-3':SUB('노동절'),
'5-5':{n:'어린이날',off:1,L:['마음만은 어린이입니다','어른이도 선물 주세요'],end:['내일의 어른 화이팅']},
'5-8':{n:'어버이날',L:['엄마 아빠한테\n전화했어?','효도는 카네이션보다 전화']},
'2027-5-13':{n:'부처님오신날',off:1,L:['번뇌를 내려놓고 걷는 중','출근도 퇴근도\n다 마음에 달렸다'],end:['성불 직전']},
'6-6':{n:'현충일',off:1,L:['오늘은 조용히 걷기','감사한 마음으로 한 걸음'],end:['오늘도 고맙습니다']},
'7-17':{n:'제헌절',off:1,L:['칼퇴를 헌법에 넣어주세요','제헌절이 다시 쉰다\n만세'],end:['잘 쉬었다!']},
'2027-7-19':SUB('제헌절'),
'8-15':{n:'광복절',off:1,L:['대한독립 만세!','빛을 되찾은 날\n햇빛도 뜨겁다'],end:['만세!']},
'2027-8-16':SUB('광복절'),'2027-9-14':CHU,'2027-9-15':CHU,'2027-9-16':CHU,
'10-3':{n:'개천절',off:1,L:['하늘이 열린 날\n퇴근길도 열렸다'],end:['잘 쉬었다!']},
'2027-10-4':SUB('개천절'),
'10-9':{n:'한글날',off:1,L:['회의 말고 모임\n리마인드 말고 귀띔','세종대왕님 감사합니다\nASAP는 좀 그래요'],end:['잘 쉬었다!']},
'2027-10-11':SUB('한글날'),
'10-31':{n:'핼러윈',L:['무서운 얘기 해줄까?\n내일 월요일','퇴근 안 시켜주면\n장난칠 거예요']},
'11-11':{n:'빼빼로데이',L:['빼빼로는\n월급처럼 얇다','하나만 주세요 진짜 하나만']},
'12-24':{n:'크리스마스이브',acc:'santa',L:['산타도 오늘은 야근이래','선물은 칼퇴로 받을게요','루돌프야 나도 태워줘'],end:['메리 퇴근마스!']},
'12-25':{n:'크리스마스',off:1,acc:'santa',L:['메리 크리스마스!','산타 할아버지\n연차 하나만 주세요'],end:['메리 크리스마스!']},
'2027-12-27':SUB('크리스마스')};
const FIRST={n:'새해 첫 출근',acc:'party',cap:()=>'새해 첫 퇴근까지',L:['새해 첫 출근!\n벌써 집에 가고 싶다','새해 복 많이 받으세요\n(오늘만 서른 번째)','올해도 잘 부탁드립니다\n(제발요)','작년에 미룬 일이\n나를 기다리고 있었다','비밀번호가\n기억 안 난다',()=>`${YEAR - 1}년이라고 쓰고\n지우는 중`,'새해 목표: 칼퇴\n오늘부터 1일','작심삼일도\n오늘 끝났다','올해 연차 충전 완료!\n언제 쓰지','시무식 말고\n종무식 주세요'],end:['새해 첫 퇴근!!','올해 첫 칼퇴 성공','이제 이걸 1년 더...']};
const LANDS=["대한민국","중국","몽골","러시아","","독일","프랑스","핀란드","스웨덴","영국","우크라이나","헝가리","보스니아 헤르체고비나","이탈리아","베트남","태국","파푸아뉴기니","호주","필리핀","말레이시아","인도네시아","일본","캐나다","미국","카자흐스탄","우즈베키스탄","투르크메니스탄","이란","이라크","시리아","이스라엘","이집트","인도","파키스탄","아프가니스탄","아랍에미리트","북한","벨라루스","폴란드","체코","스페인","대만","싱가포르","부탄","네팔","리투아니아","아이슬란드"];
const TRIPS=[['파리',48.86,2.35,8966,'ABBCDDDDDDDDDDDDEEEFG'],['런던',51.5,-0.12,8858,'ABBCDDDDDDDEEEDHHIEEJ'],['로마',41.9,12.5,8967,'ABBCCDDDDDDDDDDDKKLMN'],['하노이',21.03,105.85,2742,'AEEEEEBBBBBBBBBBBBBOO'],['방콕',13.75,100.5,3725,'AEEEBBBBBBBBBBOOOPPPP'],['시드니',-33.87,151.2,8329,'AEEEEEEEEEEEQQERRRRRR'],['발리',-8.41,115.19,5258,'AEEEEEEEESSEEETEUEUEU'],['도쿄',35.68,139.69,1151,'AAAAEEEEEEEEEEEVVVVVV'],['뉴욕',40.71,-74,11052,'ABBDDDEDEEEEEWDEEEWWE'],['하와이',21.31,-157.86,7309,'AEEEEEEEEEEEEEEEEEEEX'],['밴쿠버',49.28,-123.12,8158,'AEDDEEEEDEEEEEXEEEWWW'],['이스탄불',41.01,28.98,7955,'AEBBCCCCCDYYYYYYDDEEE'],['카이로',30.04,31.24,8487,'AEBBCCCCBBYYYZ[E\\]^_`'],['두바이',25.2,55.27,6786,'AEEBBBBBBBBBBaabbc\\\\d'],['헬싱키',60.17,24.94,7058,'AeBBCDDDDDDDDDDDDDDDH'],['바르셀로나',41.39,2.17,9603,'ABBCDDDDDDDDDDDfghFGi'],['타이베이',25.03,121.56,1486,'AAEEEEEEEEEEEEEEEEEEj'],['싱가포르',1.35,103.82,4674,'AEEEEBBBBEEEEEEEEEEEk'],['뭄바이',19.08,72.88,5597,'AEBBBBBBBBBBBlmaaaaaa'],['프라하',50.08,14.44,8249,'ABBBCDDDDDDDDDDDDDngh'],['레이캬비크',64.15,-21.94,8380,'ABBBBDDDEDDDEEEEEEEDo'],['울란바토르',47.92,106.9,1995,'AeeEBBBBBBBBBBCCCCCCC']];
const settingsOf = ctx => ctx.settings ?? Object.fromEntries(Object.entries(widget.settings).map(([key, s]) => [key, s.default]));
const LINES = ["퇴근은 배신하지 않아", "회의가 회의를\n낳는 중", "네 알겠습니다!\n(모름)", "월급이\n스쳐 지나갔다", "내일의 나야\n부탁해", "커피로 움직이는 중", "넵! 넵넵! 넵...", "자리 비움 (해외)", "연차 쓰고 싶다", "칼퇴가\n최고의 복지", "최종_진짜최종_v3", "집에 가고 싶다\n(이미 가는 중)", "영혼은 먼저 퇴근함", "오늘도 출근한\n나 대단해"];
const WEEK = { 1: ["주말이 있었나요?", "월요일은\n왜 매주 오는 걸까", "몸만 출근했습니다", "이번 주 목표:\n금요일까지 생존", "일요일 밤의 나\n왜 안 잤어", "주간회의에서\n숨 참는 중", "아직 월요일이라니\n신고합니다", "주말에 뭐 했냐고요?\n누워 있었습니다", "비밀번호 틀림\n(3회)", "금요일의 내가\n일을 두고 갔다", "월요병은\n산재 안 되나요", "영혼 배송 중\n(수요일 도착 예정)"], 2: ["아직도 화요일?", "월요일보다\n화요일이 더 길다", "어제도 월요일\n오늘도 월요일 느낌", "화요일은\n존재감이 없다 나처럼", "이번 주\n벌써 지침", "화요일이라\n화가 나는 걸까", "주말까지\n아직 한참 남음", "어제 한 다짐\n오늘 취소합니다"], 3: ["반 왔다!!", "수요일은\n수고했어의 수", "이제 내리막길이다", "월요일도 금요일도\n똑같이 멀다", "오늘만 지나면\n거의 금요일", "일주일의 배꼽", "물 반 컵 남은 기분", "주말이\n희미하게 보인다", "수요일엔\n칼퇴가 국룰", "중간 점검:\n체력 12%"], 4: ["금요일인 줄 알았다", "목요일이라\n목이 빠지게 기다림", "하루만 더\n진짜 하루만 더", "마음은 이미\n금요일 저녁", "내일만 오면\n나는 자유다", "목요일의 커피는\n약입니다", "금요일 예고편\n상영 중", "거의 다 왔는데\n제일 힘들다"], 5: ["오늘은\n뭐든 용서됩니다", "월요일의 나야\n미안하다", "금요일 오후 회의는\n반칙입니다", "발걸음이\n저절로 가벼움", "지금 들어온 일은\n다음 주 일입니다", "불금?\n침대에서 보냅니다", "메일 제목:\n월요일에 볼게요", "오늘 화내는 사람\n아무도 없음", "주말 계획:\n계획 없음", "가방이\n먼저 퇴근 준비함", "금요일엔\n상사도 사람이다", "3일 같은\n이틀을 보내자"] };
const BAND = { open: ["컴퓨터 켜지는 중\n나는 아직", "커피 수혈 중", "앉자마자\n퇴근하고 싶다", "좋은 아침입니다\n(안 좋음)", "지하철에서\n이미 하루 다 씀", "메일 47통\n못 본 척", "1분 전 도착\n오늘도 완벽했다", "업무 시작 전\n심호흡 세 번", "아침 먹었냐고요?\n욕은 먹었습니다", "엘리베이터에서\n눈 안 마주치기"], lunch: ["뭐 먹지 회의가\n제일 진지함", "아무거나요\n(아무거나 아님)", "11시 50분부터\n손이 안 움직임", "점심값이\n나보다 빨리 오른다", "오늘 메뉴가\n오늘의 전부", "양치하고 오면\n5분 지나 있음", "식후 산책은\n업무의 연장입니다", "밥 먹고 왔더니\n일이 자랐다", "디저트 배는\n따로 있습니다", "점심시간만\n두 배로 빠르다"], after: ["눈 뜨고 자는 중", "고개 끄덕임 =\n졸음입니다", "시계가\n고장 난 것 같다", "당 떨어졌다\n간식 서랍 어디야", "3시인데\n체감 6시", "화면 보호기와\n눈싸움 중", "커피 세 잔째\n심장만 출근함", "스트레칭인 척\n기지개", "탕비실로\n순간이동", "방금 뭐 하려고\n이 창 열었더라"], talk: ["넵 = 네\n네넵 = 살려주세요", "확인 부탁드립니다\n(세 번째)", "검토해볼게요\n= 안 할게요", "간단한 건데요\n= 안 간단함", "혹시 바쁘세요?\n= 일 드릴게요", "편하게 말해보세요\n= 말하지 마세요", "좋은 의견이네요\n= 다음 안건", "가능하면 오늘까지\n= 무조건 오늘", "참고만 하세요\n= 꼭 하세요", "시간 되실 때\n= 지금"] };
const ANY = ["회의 결론:\n다음 회의", "최종.pdf\n최최종.pdf", "엑셀이\n나를 거부했다", "연차 13개\n마음속으론 다 씀", "바쁜 척\n장인입니다", "저장 안 했는데\n꺼졌다", "읽씹 아니고\n생각 중입니다", "월급은\n지나가는 손님", "퇴사는 말로만\n7년 차", "오늘도\n티 안 나게 열심히"];
function usual(day, since, hour, n, tomorrow) {
const turn = (hour + n) % 3, part = Math.floor(hour / 3), week = WEEK[day.getDay()], band = since < 90 ? BAND.open : hour >= 11 && hour < 14 ? BAND.lunch : hour >= 14 && hour < 17 ? BAND.after : BAND.talk;
if (turn === 0 && week) return pick(week, Math.floor(n / 7) * 3 + part);
if (turn === 1) return pick(band, n + hour);
return tomorrow?.off ? `내일 ${tomorrow.name ?? tomorrow.n}!\n오늘만 버티자` : pick([...ANY, ...LINES, ...BAND.talk], n * 3 + part);
}
const HOT = ["지금 일\n주지 마세요", "새 메일 안 본\n눈 삽니다", "회의? 내일요", "가방 지퍼\n살짝 열어둠", "모니터는 켜져 있고\n마음은 꺼짐"], LAST = ["엉덩이 뗄\n준비 완료", "가방 이미 쌌음", "PC 종료 버튼에\n손 올려둠"];
const OFF = ["출근 안 해도 되는\n아침이 최고", "이불 밖은 위험해", "아무것도 안 하는 중\n(최선을 다해)", "월요일은\n없는 요일입니다"];
const table = d => { const k = `${d.getMonth() + 1}-${d.getDate()}`; return DAY[`${d.getFullYear()}-${k}`] || DAY[k] || null; };
const free = d => !!table(d)?.off || !(d.getDay() % 6);
function special(d) {
if (d.getMonth() === 0 && d.getDate() < 9 && !free(d)) { let first = true; for (let i = 1; i < d.getDate(); i++) if (!free(new Date(d.getFullYear(), 0, i))) first = false; if (first) return FIRST; }
return table(d);
}
function minutes(text, fallback) { // "9", "18:30", "6:30 pm", "오후 6시"
const m = /(\d{1,2})(?:\s*[:시]\s*(\d{1,2}))?/.exec(text || ""); if (!m) return fallback;
let h = +m[1]; if (/pm|오후/i.test(text) && h < 12) h += 12; if (/am|오전/i.test(text) && h === 12) h = 0;
return h > 24 || +(m[2] || 0) > 59 ? fallback : h * 60 + +(m[2] || 0);
}
const when = (ms, off, min) => { const x = new Date(ms); return new Date(x.getFullYear(), x.getMonth(), x.getDate() + off, 0, min).getTime(); };
const pick = (list, i) => { const v = list[((i % list.length) + list.length) % list.length]; return typeof v === "function" ? v() : v; };
function status(ctx) {
const s = settingsOf(ctx), A = minutes(s.dayStart, 540); let B = minutes(s.dayEnd, 1080); if (B <= A) B += 1440;
const now = ctx.now, today = new Date(now);
for (const off of [-1, 0]) { const a = when(now, off, A), b = when(now, off, B); if (!free(new Date(when(now, off, 720))) && a <= now && now < b) return { mode: "work", a, b, day: new Date(a) }; }
const a = when(now, 0, A), b = when(now, 0, B);
return { mode: free(today) ? "rest" : now < a ? "before" : "done", a, b, day: today };
}
function facts(ctx) {
const st = status(ctx), { mode, a, b, day } = st, now = ctx.now; YEAR = day.getFullYear();
const sp = special(day), left = (b - now) / 60000, hot = mode === "work" && left <= 60 ? (left <= 10 ? 2 : 1) : 0;
const n = dayOf(day.getTime(), ctx.timeZone), slot = Math.floor(now / 3600000), step = hot === 2 ? b - 600000 : hot ? b - 3600000 : Math.max(a, slot * 3600000), trip = TRIPS[n % TRIPS.length], p = mode === "work" ? Math.round((step - a) / (b - a) * 40) / 40 : mode === "done" ? 1 : 0;
const land = LANDS[trip[4].charCodeAt(Math.min(20, Math.floor(p * 20))) - 65], hour = new Date(now).getHours();
const tomorrow = new Date(when(now, 1, 720)), soon = special(tomorrow), specials = sp ? sp.L : [];
let lines = mode === "rest" ? (sp ? specials : soon === FIRST ? ["내일 새해 첫 출근...\n이불 밖은 위험해"] : OFF) : mode === "done" ? sp?.end || ["퇴근이다!", "고생했다 나 자신", "집에 간다!!"] : hot === 2 ? LAST : sp ? specials : hot ? HOT : [usual(day, (now - a) / 60000, hour, n, soon)];
if (mode === "work" && hot === 1 && sp && slot % 2) lines = HOT;
let next = "";
for (let i = 1; i < 200 && !next; i++) { const d = new Date(when(now, i, 720)), t = table(d); if (mode === "rest" ? !free(d) : t?.off) next = `${mode === "rest" ? "출근" : t.n} D-${i}`; }
const west = ((trip[2] - 127 + 540) % 360) - 180 < 0;
const cap = mode === "work" ? hot === 2 ? "진짜 곧 퇴근!!" : hot ? "곧 퇴근!" : sp?.cap ? sp.cap() : "퇴근까지" : mode === "before" ? (sp === FIRST ? "새해 첫 출근까지" : "출근까지") : mode === "rest" ? sp?.n || "주말" : "오늘 근무 끝";
return { mode, hot, p, cap, capShort: cap.replace(/^올해 |^새해 첫 | 대체공휴일$/, "").replace(/까지$/, mode === "work" && cap.startsWith("올해") ? "" : "까지"), big: mode === "rest" ? "쉬는 날" : mode === "done" ? "퇴근!!" : "", say: pick(lines, slot + n), from: "서울", city: trip[0], to: [trip[1], trip[2]],
place: mode === "work" ? (p < .05 ? "서울 출발" : (land || "바다") + " 지나는 중") : mode === "done" ? trip[0] + " 도착" : mode === "rest" ? "서울에서 쉬는 중" : `오늘은 ${trip[0]}까지`, short: `서울 → ${trip[0]}`, next,
pose: mode === "done" ? "done" : mode === "rest" || mode === "work" && hour === 12 ? "eat" : mode === "work" && !land ? "swim" : slot % 2 ? "b" : "a", look: ctx.state.look, acc: sp?.acc || "none", flip: west,
sky: mode === "done" ? "done" : hot === 2 ? "red" : hot ? "late" : hour < 6 || hour >= 20 ? "night" : hour < 10 ? "morning" : "day", night: mode === "done" || hour < 6 || hour >= 20, party: mode === "done" || sp === NY, largeText: ctx.largeText };
}
const spoken = d => `${d.cap} ${d.big} ${d.place}. ${d.say.replace(/\n/g, " ")}`;
function left(ctx) { // "2시간 51분", in the last hour "-43분"
const { mode, a, b } = status(ctx), m = Math.max(1, Math.ceil(((mode === "work" ? b : a) - ctx.now) / 60000)), h = Math.floor(m / 60);
return mode === "work" && m <= 60 ? `-${m}분` : [h ? h + "시간" : "", m % 60 ? m % 60 + "분" : ""].filter(Boolean).join(" ");
}
function pixelTime(ctx, w, h, color, box = {}) {
if (ctx.state.live) return clock(ctx, Math.min(h - 8, w / 4.2), color, { ...box, width: w, height: h });
const t = left(ctx), parts = t.match(/[-\d]+|[^-\d ]+/g), u = Math.max(1, Math.round(h / 38 * 3) / 3), digit = x => /\d/.test(x), gap = 2 * u;
const size = k => parts.reduce((n, x) => n + (lettersWide(x) + 1) * (digit(x) ? k : u) + gap, 0) + (parts.length > 2 ? 3 * u : 0);
let k = Math.floor((h - 3) / 11 * 3) / 3; while (k > 1 && size(k) > w) k -= 1 / 3;
const part = x => { const n = lettersWide(x) + 1, big = digit(x), rows = big ? 11 : 12, z = big ? k : u, data = []; for (let y = 0; y < rows; y++) for (const [m, bits] of letters(x)) for (let i = 0; i < m; i++) data.push(bits[y] >> 11 - i & 1);
return Dots({ data, columns: n, gap: 0, shape: "square", color, empty: "clear", width: n * z, height: rows * z, label: x }); };
return HStack({ align: "bottom", spacing: gap, ...box, width: w, height: h, frameAlign: "leading" }, parts.map((x, i) => i === 2 ? HStack({ padding: { leading: 3 * u } }, part(x)) : part(x)));
}
function clock(ctx, font, color, box = {}) {
const { mode, a, b } = status(ctx), end = mode === "work" ? b : a, hot = mode === "work" && b - ctx.now <= 3600000;
const t = Text({ timerInterval: [Math.min(ctx.now, end - 1000), end], countsDown: true, font, weight: "heavy", design: "rounded", monospacedDigit: true, color, lineLimit: 1, minScale: .6, textAlign: "leading", maxWidth: "infinity", frameAlign: "leading" });
return HStack({ spacing: 1, ...box }, hot ? Text("-", { font, weight: "heavy", design: "rounded", color }) : null, t);
}
function tiny(d, k) {
const g = pixels(d.pose, d.look, d.acc), hair = pixels(d.pose, d.look, "none")[0][6], light = q => { const n = parseInt(q.slice(1), 16); return ((n >> 16) * .3 + (n >> 8 & 255) * .59 + (n & 255) * .11) / 255; };
const swim = d.pose === "swim", gap = g.length - 4;
const data = g.flatMap((row, y) => { const r = row.map(q => !q || q === "#141a33" || swim && y === gap ? 0 : swim && y > gap ? (q === "#ff7a2f" ? .25 : 1) : q === "#ffcf9f" ? 1 : q === hair || light(q) < .35 ? .12 : Math.round((.3 + .6 * light(q)) * 20) / 20); return d.flip ? r.reverse() : r; });
return Dots({ data, columns: 14, gap: 0, shape: "square", color: "white", empty: "clear", width: 14 * k, height: g.length * k, label: "걷는 직장인" });
}
function dotted(t) {
if (lettersWide(t) > 104) t = t.replace(/까지$/, "");
if (lettersWide(t) > 104) return Text(t, { font: 13, weight: "semibold", lineLimit: 1, minScale: .6 });
const n = lettersWide(t), data = []; for (let r = 0; r < 12; r++) for (const [w, rows] of letters(t)) for (let i = 0; i < w; i++) data.push(rows[r] >> 11 - i & 1);
return Dots({ data, columns: n + 1, gap: 0, shape: "square", color: "white", empty: "clear", width: n + 1, height: 12, label: t });
}
const road = p => Dots({ data: Array.from({ length: 12 }, (_, i) => i < Math.round(p * 12) ? 1 : .3), columns: 12, gap: .25, shape: "square", color: "white", width: 80, height: 6, label: "오늘 걸은 길" });
const counting = ctx => ["work", "before"].includes(status(ctx).mode);
const EDGE = { night: ["#0d1436", "#1b2657", "#33407c"], morning: ["#2f7fc4", "#69b3e6", "#bfe3f5"], day: ["#1f73b8", "#4ea2d9", "#93cdee"], late: ["#3b3f86", "#a45a86", "#f0935a"], red: ["#4a2a68", "#c04a5c", "#ffb04f"], done: ["#141a44", "#41316f", "#8d4b80"] };
widget = {
layout: 2,
largeText: true,
settings: {
dayStart: { title: "출근 시간", type: "text", default: "9:00" },
dayEnd: { title: "퇴근 시간", type: "text", default: "18:00" },
},
initialState: { look: 0, live: 0 },
refreshMinutes: 15,
render(ctx) {
const d = facts(ctx);
return ZStack({ align: "topLeading", fullBleed: true, containerBackground: { linear: EDGE[d.sky] } },
Canvas({ key: JSON.stringify(d), label: spoken(d) }, (c, w, h) => picture(c, w, h, d)),
places(ctx, d).map(({ name, offset, width, height, color }) => name === "timer"
? counting(ctx) ? pixelTime(ctx, width, height - 2, color, { offset: { x: offset.x, y: offset.y + 5 } }) : null
: Button({ action: "dress", label: "옷 갈아입기", offset }, Rectangle({ fill: "clear", width, height }))));
},
timeline(ctx) {
const { a, b } = status(ctx), far = [a, b - 3600000, b - 600000, b, when(ctx.now, 1, 0), when(ctx.now, 1, minutes(settingsOf(ctx).dayStart, 540))].filter(t => t > ctx.now + 1000).sort((x, y) => x - y);
const first = Math.ceil((ctx.now + 1000) / 60000) * 60000, near = Array.from({ length: 60 }, (_, i) => first + i * 60000), stop = near.findIndex(at => !counting({ ...ctx, now: at }));
if (!counting(ctx)) return far.slice(0, 5).map(at => ({ at, state: { live: 1 } }));
if (stop < 0) return near.map((at, i) => ({ at, state: { live: i === 59 ? 1 : 0 } }));
return [...near.slice(0, stop + 1), ...far.filter(at => at > near[stop]).slice(0, 2)].slice(0, 60).map((at, i) => ({ at, state: { live: i > stop ? 1 : 0 } }));
},
relevantNow(ctx) { const { mode, b } = status(ctx); return mode === "work" && b - ctx.now <= 3600000; },
actions: { dress(ctx) { ctx.state.look = (ctx.state.look + 1) % 16; ctx.state.live = 0; } },
extraWide: ctx => widget.render(ctx),
lockScreen: {
circular: ctx => { const d = facts(ctx), { mode, a, b } = status(ctx); return VStack({ spacing: 0 }, tiny(d, 2),
counting(ctx) ? Text({ timerInterval: [Math.min(ctx.now, (mode === "work" ? b : a) - 1000), mode === "work" ? b : a], countsDown: true, font: 11, weight: "bold", design: "rounded", textAlign: "center", lineLimit: 1, minScale: .7, width: 46 }) : Text(mode === "rest" ? "휴일" : "퇴근!", { font: 12, weight: "bold" })); },
rectangular: ctx => { const d = facts(ctx); return HStack({ spacing: 7, maxWidth: "infinity", frameAlign: "leading" }, tiny(d, 3),
VStack({ align: "leading", spacing: 1, maxWidth: "infinity", frameAlign: "leading" }, dotted(d.cap),
counting(ctx) ? pixelTime(ctx, 100, 22, "white") : Text(d.big, { font: 19, weight: "heavy", lineLimit: 1, minScale: .7 }),
d.mode === "work" ? road(d.p) : Text(d.next, { font: 12, color: "secondary", lineLimit: 1, minScale: .7 }))); },
inline: ctx => { const { mode, a, b } = status(ctx); return counting(ctx) ? HStack(Text(mode === "work" ? "퇴근까지" : "출근까지"), Text({ date: mode === "work" ? b : a, style: "timer" })) : Text(mode === "rest" ? "오늘은 쉬는 날" : "퇴근 완료"); },
},
};
// PARTS: check.mjs adds all from here to the end. Leave it out when you copy this file.
function __parts() {
const DAY = 86400000;
const dayAt = (year, month, day) => Date.UTC(year, month - 1, day) / DAY;
const FORMATS = new Map(), formatOf = (locale, options) => { const key = locale + JSON.stringify(options); if (!FORMATS.has(key)) FORMATS.set(key, new Intl.DateTimeFormat(locale, options)); return FORMATS.get(key); };
const dayOf = (when, zone) => {
if (typeof when === "string" && /^\d{4}-\d{2}-\d{2}([T ][\d:.]+)?$/.test(when)) return dayAt(+when.slice(0, 4), +when.slice(5, 7), +when.slice(8, 10));
if (typeof when === "number" && Math.abs(when) < 1e7) return when;
const date = new Date(typeof when === "number" && when >= 1e9 && when < 4e9 ? when * 1000 : when ?? NaN), p = {};
if (isNaN(date)) return NaN;
for (const { type, value } of formatOf("en-US", { timeZone: zone, year: "numeric", month: "numeric", day: "numeric" }).formatToParts(date)) p[type] = +value;
return dayAt(p.year, p.month, p.day);
};
for (const [name, part] of Object.entries({ dayOf })) globalThis[name] ??= part;
}
// END OF PARTS
