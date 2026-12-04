Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378729;
	b=tvv9Ye/RAhmwyvd4FXh2hFAGG7AbfRL6UmdfZ0z7dMowZKv77oSNVEcJE+Otd2umA+ML
	 TnSSf4fdu1llewfXeYWjpsyWTnOd1sW1KMhMdXWpR6SUJakrCSpsV3h1SF92fvH3TQf99
	 gW9W00fuPqSenxfyL3aJuchX11+/1tni5CN6O2B3klHO+drT5iq8FfkE97oCNPtjGpTLV
	 J+FBPHXSBTO4rPWOHa5STq6LhP+xyrJpT7xKfk0KgbKStVB/2/Vod2SiffkR4mM+YGhc/
	 n/rmimP6DeNNTKrrK3BSjla1Zkj6hPFlIYJNfkFabxfH9QnkbUsk590s4+cyy3Vex3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/JD3YirJJixHkSqqH0Z991jSdoBn0CUunXmYT+zPoKw=;
	b=l3ethia/98tBaIlPiW5jaRDgJFIh8s/E9jfdxV9wrEoKslc1S9LFJJhJO8LjuN6r/l0r
	 Cksi6n9RQcEbOBSlIYZSSl/6FLXxJ+J7Q9hadZ1jh95QfN85GqEL8t73QUBmFWrxD/2fP
	 lFJH+27N2qc6UV6rvAAceLvxz+Rh41EJmfaszeBFFj/QNUZe4KNq5NtbA293qyNvVprQW
	 dTwU3qUKpJEHxx8EQ6dv2sAbuiyPiTJO2SO21l8prJJI8rM9ofmwwHnoyrL9qTVjUAHiN
	 Q2wdg2vuc/+iUAByUqnNmfhzFN15pezEVUDItO5IVFZVXbYV8xl7xw23xyfqRoh5K3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="wJSpw/XD";
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E481606A683
	for <linux-samsung-soc@vger.kernel.org>; Fri,  4 Dec 2026 10:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E481606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wJSpw/XD
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5127c7abd5so139937666b.3
        for <linux-samsung-soc@vger.kernel.org>; Fri, 04 Dec 2026 02:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378727; x=1796983527; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/JD3YirJJixHkSqqH0Z991jSdoBn0CUunXmYT+zPoKw=;
        b=wJSpw/XDbcZPH5mpVMucbXocc5h+seCojElZ+aKiFzHl8sThY5ZYDQFW8TWTdRYBUl
         FEtnoH/EVV69uS9Wl02NNSCMa840jKBK0w4gyU6P4woo3KEFRifkXls/LZcGFiogkFhe
         75dx+pTCzWb6ilk4VfaPQsQgzSTr7ACrgzyZowNOLGskmFiCoaI/Mwp/YCkO8X4/8m9w
         dX3tDNw/ClQ4sBGEf3e3yzJkRWaguZHQ0KBQlZH7dAGYiCI2juFgQxy1jJmqOT2HKTg7
         DotEO32B2E3b1JgmjWnkIsJzrS4awIPCkX0Y13tIifcnJZz64DhlqEmsHKIav5Ty4Pm5
         2cww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378727; x=1796983527;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/JD3YirJJixHkSqqH0Z991jSdoBn0CUunXmYT+zPoKw=;
        b=0NcvtQqCXFixpMa0htG8d/dyTFb00QgPwK51rOrE6CtLEoa15457fgkj/q1BILi0fm
         ri0a/5HPffEHfTXd9g6lil1VyhkRwGU3TziWk+v1F2Pw6VL3qUJAaRsZ3H+YItt+0+Nm
         VfxN2qA9xdL2cQO2g51GB+BjMtmRMD8O4yA2vH9ejZukUgxuPPajfyoRqIw81S0lVbxb
         1uxB+eie798Nz3V7j/v4Glj+ttEkDifK54guC8IjQJbdvxwZ+AkqEim7cZMqG9DvWNuo
         YGzbC+G4n8m1KniMyNporcbzSVJcLzgoAgmSP24sSaG7uxQnNqppKacvmAMCA8G7jPSN
         JAUg==
X-Forwarded-Encrypted: i=1; AL+hErGQUyvfHp/xA3D+EdaaTPgrrnsl4KsjVEliFLIQh4vRbkfDF3S2RDTxty3ctH2xVselekFYQe6/YFnbO8ydvpnR6Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8eeAhDf7z4YAtRkGkoOSILMkKzwyV1Jw0fJQ/R45lyrpWcAwR8
	ddAlalaAJCT22mGCfQ+709OCZUP+1VWz53EUNUmMpx1glM+O+tXM2WWh862knqjIvQA=
X-Gm-Gg: AZFdTZf1S/fRFW5aTKqdrqI4C5JDV5NqDpjgk5Zlp7qDNaS/Tjn5/d/pt4FRIljYod0
	wr8wMdFcUfuiTWzf4dk7E9ELllsMl3Jo4DuxYlMP3PXG+U+QpI83Powk5XJLmjJ+nmnXkSezbTM
	+NJ7yQYA1Jh4aNm/to4RfH0ZyADuN/3f7fNTm8pjW+ry6WdUjx6rIQIUuSkxnqiP4A6c4s1kTc1
	k3Z2lFUb10SzRqqg8tgFnInuNd6MfMbQLtElsfr2OAQ5fk1X4RFG5kt2GvBqHTkwSW0P3Fq5ZVC
	A8xmfPRJB3yBtJcfZxE7w3mpqH0IyfiM60af+DbaTZSCs1be8DZNeHdOkz01cOwxiaOG0o5RzZ2
	oLIQ+VNi0QwcW8+z054BgA0SaF80LmJuFasduWAsRshFqgPnQEqulMUebB8aaoCHfnqmBUxCBLy
	CvIkspHFIY3gNvitZ2L0rR4Kzi5KMK4RRNa8VA93aXMRMUIhCtchVPOEDFTc5uktTRCcrDUUsFj
	7PcQd1tqMek0jBtg4BtG9iFw63Iw5oY+8qdJNr/EXfCI1rBkmN+mAJ2nOWfEUI/MijTn5Lv0vrK
	1PKD+qAO4AwnSWPJsS6/9CIe0xav/MAM3BRrO7jFrMOSlF6uyJGO5BvL+hR8qqyYsFhOO3y/DQ+
	4JTAyxSCwyImmWw8C/19ZLPxzlA57nUku6qmc1/w=
X-Received: by 2002:a17:907:790b:b0:c41:960c:8c62 with SMTP id a640c23a62f3a-c52625b552amr87400666b.30.1796378726686;
        Fri, 04 Dec 2026 02:05:26 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:26 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:24 +0000
Subject: [PATCH v2 2/6] arm64: dts: exynos: gs101: tune CPU thermal zones
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-2-614fe39140ce@linaro.org>
References: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
In-Reply-To: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The GS101 CPU thermal zones are polled every 250 ms while a passive
trip is exceeded and have no sustainable-power.

A 250 ms polling period is too slow for these clusters: on Pixel 6 with
both Cortex-X1 cores loaded, the big cluster zone rises from 85 °C to
above 100 °C from one sensor reading to the next (about 13 ms apart).
With all eight cores loaded for 60 s under step_wise, the big cluster
zone reaches the hot trip at 100 °C, where the hardware throttles the
CPUs. power_allocator recomputes its power budget only on zone updates,
which outside TMU interrupts happen once per polling period. Without
sustainable-power, it estimates the budget from the lowest OPPs and
keeps the big cluster at 851-984 MHz for about 90% of an 8 s dual-X1
run.

Poll every 10 ms instead. Add sustainable-power, lower the switch-on
trips from 80 °C to 70 °C and raise little-mitigate from 90 °C to
95 °C; these are the values of the vendor kernel's gs101.dtsi
(sustainable_power, switch-on and control temperature), and boards can
override them.

The vendor kernel polls every 50 ms. 50 ms suffices for step_wise, but
not for power_allocator: with the gains it derives from
sustainable-power (100 mW/K above and 200 mW/K below the control
temperature of the big cluster) it oscillates at 50 ms and at 20 ms,
and is only steady at 10 ms. The vendor kernel's own controller uses
60 mW/K. Using the vendor's k_po/k_pu/k_i/integral_cutoff gains via
sysfs stabilizes power_allocator at 50 ms (5-7 interrupts, 92-93 °C,
1.05-1.11 M iter/s), but those gains have no DT binding.

Pixel 6, non-debug kernel. Columns are TMU interrupts, peak temperature
of the big cluster zone and the throughput of a busy loop on the two
Cortex-X1 cores in million iterations per second. Measured with
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" and
"thermal/drivers/samsung: acpm-tmu: add .get_trend()" applied; all rows
but the first have sustainable-power and the updated trips applied.

Both Cortex-X1 cores loaded for 8 s, 2 to 10 runs per cell from up to
three boots:

  polling (ms)  step_wise                  power_allocator
  250 (before)  2-6 96-99 °C 1.01-1.12   29-30  81-89 °C 0.48-0.52
  250           4-8 95-99 °C 1.01-1.12   30-32  91-93 °C 0.80-0.87
  50            3-4 93-95 °C 1.09-1.18   97-116 91-93 °C 0.87-1.02
  20            3-4 91-93 °C 1.06-1.15   5-202  90-92 °C 0.79-1.09
  10            3-4 93-95 °C 1.08-1.18   4-6    89-91 °C 1.03-1.14

All eight cores loaded for 60 s, 1 to 7 runs per cell:

  polling (ms)  step_wise                   power_allocator
  250 (before)  11-75 100-101 °C 0.68-0.74  368   84 °C    0.42
  250           44-46 101 °C     0.69-0.73  162   99 °C    0.52
  50            5-6   95-98 °C   0.75-0.80  573   97 °C    0.51
  20            5     92-94 °C   0.71-0.79  5-389 91-92 °C 0.62-0.78
  10            5     91-93 °C   0.70-0.79  4-5   91-92 °C 0.69-0.77

A zone is only polled while its switch-on trip is active (above 70 °C
until cooling below 68 °C), so an idle phone is not polled at all. With
the switch-on trips lowered so that all three zones of an idle phone are
polled continuously, polling takes less than 1% of one CPU at 10 ms,
and the battery current rises by 42-49 mA at 10 ms, 20 ms and 50 ms
alike, and by 24 mA at 250 ms.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
index b81c332e6c42..4be34b4087c8 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
@@ -12,8 +12,9 @@
 / {
 	thermal-zones {
 		cpucl0-thermal {
-			polling-delay-passive = <250>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
+			sustainable-power = <200>;
 			thermal-sensors = <&tmu_top 2>;
 
 			cooling-maps {
@@ -28,13 +29,13 @@ map0 {
 
 			trips {
 				little_switch_on: little-switch-on {
-					temperature = <80000>;
+					temperature = <70000>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
 
 				little_mitigate: little-mitigate {
-					temperature = <90000>;
+					temperature = <95000>;
 					hysteresis = <5000>;
 					type = "passive";
 				};
@@ -54,8 +55,9 @@ little_critical: little-critical {
 		};
 
 		cpucl1-thermal {
-			polling-delay-passive = <250>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
+			sustainable-power = <1000>;
 			thermal-sensors = <&tmu_top 1>;
 
 			cooling-maps {
@@ -68,7 +70,7 @@ map0 {
 
 			trips {
 				mid_switch_on: mid-switch-on {
-					temperature = <80000>;
+					temperature = <70000>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -94,8 +96,9 @@ mid_critical: mid-critical {
 		};
 
 		cpucl2-thermal {
-			polling-delay-passive = <250>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
+			sustainable-power = <2000>;
 			thermal-sensors = <&tmu_top 0>;
 
 			cooling-maps {
@@ -108,7 +111,7 @@ map0 {
 
 			trips {
 				big_switch_on: big-switch-on {
-					temperature = <80000>;
+					temperature = <70000>;
 					hysteresis = <2000>;
 					type = "passive";
 				};

-- 
2.56.1.915.g69d5ec7298-goog

