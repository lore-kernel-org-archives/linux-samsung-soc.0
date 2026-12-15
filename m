Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339452;
	b=vMdTS25zBzuD80esX7CcTNZrurV8Ta0ejDmsoDpAqB20wKBUh/zViBSnNorMICiG7Hjo
	 oCasOQBLHOBxg6N66MGAA7wJwrfMQT7IY9Nle4fnCsH/zPGsVkRKzFV4UogQuneE9BgHy
	 iK14/njCq9go7yiMry6CuClBbwA3qwETpdQTkoBMXHrc7b6fXQwV7UT3wVElCq06jcgBr
	 CMLxCZ7bDiG5dc9DstFndX5VzskxLfGgrPmvDIJSIZbAN1wLoOaVvIezw704n2rqX44cL
	 2D5m1w/UCf3xNA9EfT5IErHddSPscy2tbqDKcbvNK8NtfhEnE/toywcVPRJK8tplb7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+DviUS7LzbOFd8bjSpqguRnpvVkj3cwTY5RwDtNQ6IE=;
	b=bpEwgTBxcP3LaMizdLgSbkQmiVRQgFpOXtMAMk5rFpr0pN30Kp0sV7eXzleoHQMVp0bp
	 mM9JRbBJDv3PODIwkPO/VOifbv4KtUicOm54YOjaP2kOkDW1poyC5BhRNnDvXW1eJyySp
	 bMtDpT1TY9X7HPNAMOq2rxdpP+A+qtpax99EdJLm+47TVdE2+bCivY48g50l109QLQ1Lo
	 waRXN9NiYvgQfeRvgZWKLr8FOLko8gy261pemwWddkIOiEi2rgS+04vkt7Yv76HHjbnFY
	 Jbnd1YCsoUc1XSbWBm9nyvvOGZxREIgnTnd+obTXaVXQUdJvs5CxgV2NZ3XBRPcNsKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="VIHDMkr/";
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5B4606A324
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 12:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB5B4606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VIHDMkr/
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so964600a12.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 04:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339450; x=1797944250; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+DviUS7LzbOFd8bjSpqguRnpvVkj3cwTY5RwDtNQ6IE=;
        b=VIHDMkr/h2PZcDT6+/d9frH5q4oYnX6zcv26GMwAQPUbHr5JS1CbiVNYWRMuJX1gVl
         EEa0jn210sxMyRujFpQaZGpJ5PiZAoz4YoEmaQopAcT6VWyYocuA+ZTXGcY66y5MHodF
         VFmdqQ2NjsRLNtW0Gd1p2pCaIO4L6IFghxE5bejSOmpfvVfxsd1LtxxlPNDb7GMUNojj
         GIFhb9FvrYDMBn591wIGhAxQ+FCtBHXyDHfb4zW22xZyLe1wL/j1zMASTSeL1Pmqc+fF
         0L1AsajU9XQ6UQ/T0P3hvI1gXOEZpvEW00xPw5gERl5nkA8fjXLYEc267rGuHjom4bL2
         SpvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339450; x=1797944250;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+DviUS7LzbOFd8bjSpqguRnpvVkj3cwTY5RwDtNQ6IE=;
        b=AArOjx9PX5yRL2DqQU7NXSwQmeGqLeGimk1K3XMxfop29Ii1tPJr+mzUbO3DCVQf6O
         5SFXounqO+8tE6JdMelEjXA1gWT9peb7nWp5UpFf3Iv5SBWAhzAyjNVCy8RyYzE9+Yn8
         kJKmUz87JI2rBnpDV3C5ZBBKWWOV4MiBzolGIxxj1g50tKahSKjKUkWQWKOklwBHkr7i
         EeywAnxXvMxtaAN+m0IYUqvPSHBqGkDnULme4iTwikVYbNn2gobRejQxNWLlyF6+1z/B
         u9sGJhQEgkRjX28OGvIC1TVV4GuQGBbM23ncxtQ34ymj/G0hg/UAD1pVFc9JfsR+60NL
         57oQ==
X-Forwarded-Encrypted: i=1; AL+hErHNXncoSCYBsAUb5pY/ywuh3XVQmvj9qCV0t49Rj4HzmEGikzGWrz9Vc3eYB+PJg/uYttYEBpeC7Bl0FGruMA6Kqg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgS9C6i0KdPixbD0hsWI3YoOhKZ6TFLqiXJClTQUFSrmxjCQ77
	aEblF05tjzeyuNZK8qXKS2DceIzbg49adz0N83hen6329j24IVO5+ZlKMakOAPt/nuk=
X-Gm-Gg: AZFdTZdk7bFBZhkA4K8DZyIEZ0KnfnWFT4siFGbvCbZ/WWK10bXGPDW9cKaw/7XxJGZ
	Qbn5iBVPzGy2CiP1ehi2kMqScBt0gwWirj/GPoCWXaciHEe9JS/Y0ee+yicpPGGE+0zGu/EAgJ3
	leBcPWxT1StpBsV8EyYMurw0lnOPxReTeY5d12c7eh4INef1F6tLFQHxqecFth2bffuwDtbytVS
	BHSENXlCZ2lvFj+TVjOPHw+VWIVlFzJ0nT3j0MPE2BlwRCyECQ0hQtdI8f+iuYeAq1KdrKTO8gt
	9jjTbpuZIfkV7vupeL7PgwWKkfztluy6R7MPs6Du5k4b6MchHYDtD6XtFvX1dzNRpRVPFvTdYaH
	SEcXSXdQ16M3x75UbP3S6trDVW9CzZYxuvba0N8Sd7FIRCIJD09kQinqnFzrPH0a9faB1Bwyt4+
	l+G00muKKwSE9KyCnX3FT8i6Nypn6gWDEJ4ImPQ86D8AT86AHaaaos8pYlBoKBABRg6ddd1/01b
	zVIxrOqhrJ+wOH8sMJTK8pdWJnA7lCa9QnQRlpmZGeQfhWXP6WqQeH2WWF9+1cb+7hr4ZXY/v1e
	4wC23gVdB5SDsdaeIrg3TqoJ+e/UbxXXhCX9ttjHsNhILDkN6+VKjaPZe7kils8dEBfEzuoTcBc
	+NdRGnLHSO3SCamUIrBuNBl+xtiqjXjGJclSlH8c=
X-Received: by 2002:a05:6402:913:b0:6ba:1331:9314 with SMTP id 4fb4d7f45d1cf-6c7f77a6924mr1335906a12.4.1797339450272;
        Tue, 15 Dec 2026 04:57:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:29 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:26 +0000
Subject: [PATCH v4 1/7] arm64: dts: exynos: gs101: tune CPU thermal zones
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
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-1-46402d9fa4d8@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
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
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The GS101 CPU thermal zones are polled every 250 ms while a passive
trip is exceeded, and they have no sustainable-power.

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
2.56.1.987.g2ec0ab4260-goog

