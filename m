Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040251;
	b=JW/RJZCJXFSIE04PC9u7R7ZiZnNR8WOeE8LKm5Qsrrd9fhNPUkcs52OhhuGz/HPxz/i6
	 pfitTdvOIdFowWiBvsMxhYk7kVrn0Y8VGq4z5lEHcIkeCAhc+eiqlcgz7i5gAb3CaKaPU
	 SSyqYJGZybXXV3sExZgrAmeM5RqsJdtD6SHmon6E/us4/xR9UYnF7/VZvMjnH0ShP/Y3x
	 n96ofQdsEObi6LQ2nwh9auH2P3bnGf5be/H6T4OTN88ai2ATjUHGD9CPVZD7eGFScHkLP
	 06GIiVrueNeSWXY4UnjYCwDV57wdN5ApDA/K+mXeRRKPcDSQPdQvAk5lhvBYOeiHH2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040251;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=e8dhD01qjS/MboS+5Upz6pkTJzU0FqlNgvjaHUAP42I=;
	b=tbh2b8zh6oTMYsS46ufdj9oah1+E3Ck7YkzbU43xPOmVCpZERw21CA/k1G6ierOZr8un
	 tsg+16GfbcMBa7Sex1/3tf+EkqyxCrHmXppBmeSzCymEFvZgTAfj0St3K9d7G1khPEwDt
	 9K8kJ3fqOXPmb1iHAtpLwDdNbhAh2kae8BZHH+i4pSmxE5/ApSXMFnuOO8YmmAsq460rD
	 mGupcVgZ+A2A16r6F+JRCgjK/c9nu1xQTCJX/542DcUfOdXJUHS3pYS8AfOIk6nFW8k91
	 w189Wp2lFvZfYtm6ApJieKF613J8hNl9q4rRgYd65dQq28RuB5ucpwt3lwNIz58wEPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lvkasz.us;
	spf=pass smtp.mailfrom=lvkasz.us;
	dkim=pass header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=pVkat2bE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=S1cKVyCD;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E98F606A31A
	for <linux-samsung-soc@vger.kernel.org>; Sat, 12 Dec 2026 01:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E98F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=pVkat2bE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=S1cKVyCD
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 790C11301373
	for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 20:50:50 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 20:50:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lvkasz.us; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797040249;
	 x=1797043849; bh=e8dhD01qjS/MboS+5Upz6pkTJzU0FqlNgvjaHUAP42I=; b=
	pVkat2bE+cf8B5eBqsexoalhtGTzKITmTaq/692YullZrmOyzfOXP3J4AuJ5ftcj
	js70yMXPDf/rnEZjtBrmrneIpfMmhMZtm9cGmUvzVWvhjmdXOuTUdU+nNHj4e9uU
	AuLU/HSZNeoc3eP6iPxTTdooiYCYwYSijidpXDmTLUdHnVzFhWo29xiImwEeE0ep
	pWsvwLu8iI1N6XaDDBPLeLoL8efQqz/CC9YKAj3onZ0kqleI+aKwriWWtbuTH9Nu
	oYyZlTOu0Q//kcSIARlRtibyWK/r8E+QYPuMZPNCKtP3wFmz+AjGti/a4YZzpYP6
	vNlO2qyUgP1V+CUvbMBarw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797040249; x=
	1797043849; bh=e8dhD01qjS/MboS+5Upz6pkTJzU0FqlNgvjaHUAP42I=; b=S
	1cKVyCDoEYsZfUae5hqL2TFJvB8NvIVTLjoBNUQ1WtaBlsrW+t4zTrIHhYhnwWdD
	WQbmNNfb1YhaBSblNfHR/sGDwigmO/mYjRi1nG3SpIVPomv2NqzexGtDnjwmvjcj
	+0i55PX3Bs20CZ29jgHLceZWPlVC+5Bq0EIq2omk0C0hhEs61I68vBKWyAnLflKc
	dv/mBShkUEy7xEfKHgRaX0UOnCIf2QS1ickBiwJybI0SS6z9IN9cMF3+3ZqipRTr
	dfrR56qDgHEXEL1N5JEKDKsqiXekMCVeZ4Gr9RQKGsEkE0+NDmfNf1srxdrZeJ0n
	CSsyMlmr7yJMtU0PpqOxQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=lvkasz.us a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797040249; d=lvkasz.us;
	mf=PGtlcm5lbEBsdmthc3oudXM+;
	rt=PGxpbnV4LXNhbXN1bmctc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:BCF6duEjfn9eT49lo9rInfNpRCTUMGA7r6APeYJmRZZ4BN3
	fZSyw1U912HGkVAJHMUSMSyI/LOPvIepi1BkRZYkcxd81rruhhD3nZK1ssrdlFd0
	Pkye3m9/wg5Urp3cRVL6qMh+hsWSEwQDw5gMYH62h1SENk9GikZ1ZMfEL7hZ6Urx
	XJgvi5/IYZvML9my0eybse6G+si/N7bXF5ODezj9v3bfszQkp7zt8vbhwQtYim2+
	z+kJYStEAp1SMfD9krr9VBXUGgGO9tmAynmCtNNaGLEQyg+S6dbpFCUv+B2OVN8Z
	611yrURKlyWX/D141bVjVsFt7j7vM/M8nCZTKYA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Fjl03ecO9Ykr+/gZyQkMjITv4v9qkbEO/IWoNlpMmN0=:qp0xM9jAHbUKDICTO42AczgU87BgSeArsrUc+rW+Jik=;
X-ME-Sender: <xms:eagcaxqV8iJvf-5LjXMZnvTNPWh8RjmjuCqVK50QRYcCP6RbezUHaw>
    <xme:eagcawBYFxQjLrYKBc9wL324Bh972BQShnhKOoPLg_iqoEmZ20T7hdJaYNyZa3IWH
    CmV_8pZREIhKvcVyW8NivaWg7vGK44g8nBiYl7gHatXkXXLUYB-bFD5>
X-ME-Received: <xmr:eagcayoJvOn_RO41cmfU7psbBsC8F5g4uG4MWBbAYeKqf68tNdyDNTFBzVUk3zQPoYHvU8sUYirFQOriCTwFgXAmOd3cGSLdnA>
X-ME-Proxy-Cause: dmFkZTGSyMamI6WQTHD7yifoXdTv+v0VHxLhrTE6PWWe6ovx+66zrJ7AH+hG/TDkIzmDcY
    Yxs/s8hNpQgANOymemRDLrGZU42tN1RWWJnOZ+aFBeXFGCTVTREuAGBzKmSyocKKM4lu6x
    OfemydBOQwM/iTWKQxLFgs4wTrMRiJFutJ1oZDim9Pur1RfRfNBa8loyApFeWC6L8QIXXv
    WkAeY/iGho5QZeGv5JCMT31MrTw22ceQ8aQybHLp1/ezHgNco0u+G1TRYcCJXIbQYLoR1c
    vs6OLTzsMpo7+1UgG+uwcIUd0nCdez3a/KN2w6Cg4y9Ctenx8jxrHt+1TilV/l1Rh+OGUa
    5Gp0T0GXfqxVinwwcgns6egL/Cjan9Tz0Q5RfWbHxbG/2AG4BhRkgI+Prenmc/MnIGporV
    J8ZpK2tDR3yPr1kTEHqIeoQWWzvNwYD1erSEvm+9vLe6qVFvtCAQnh+PonyHUyM+4Ye1hY
    T5FPjTPZccdoGDbFeMG0seb6H1eixu5pQjIlPPao2cCMu2e0H7dukP79+EYaMh81+nSKi1
    QLRYP84V2PRHgwys3GEZ0WsiMRk7uaocS5OtHprVNT9RndA4RzL1uADU1g0CIhOfBF9eYd
    pYpqpxvir5o9psiRSakHE7a4tKY/+W5MmIw73GaDPf2iv2hPco2O8krtq1Ng
X-ME-Proxy: <xmx:eagca7C3ONtBm1lQgb2rrGRcu2l4yN3PtZzehVxSRWbUfwaLNtToQg>
    <xmx:eagca9X1NO9neAJ4bhmDa2GhqJAnS9xpEuErcNxrxh-8HEaRVgfTRQ>
    <xmx:eagca9AtLeA8UdCtDi-tsRPOt-hgZlJNTYdGxOM93sayEmbBWV-KOg>
    <xmx:eagca6dmUDo_mZLdxzOBGy4f8qEY9ues1TV7bpkXs8BN4eocdCzxyA>
    <xmx:eagcaySDS_MxkDDTrO98fZa91WPLaNjrR4EkFvtXjb--5TjaoZl8uKB3>
Feedback-ID: id3904a92:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 20:50:45 -0500 (EST)
From: =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
Date: Sat, 12 Dec 2026 02:50:34 +0100
Subject: [PATCH 2/2] arm64: dts: exynos: add initial support for Samsung
 Galaxy A6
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
Message-Id: <20261212-a6lte-dts-v1-2-66de281c2791@lvkasz.us>
References: <20261212-a6lte-dts-v1-0-66de281c2791@lvkasz.us>
In-Reply-To: <20261212-a6lte-dts-v1-0-66de281c2791@lvkasz.us>
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797040235; l=15136;
 i=kernel@lvkasz.us; s=20260902; h=from:subject:message-id;
 bh=qp0xM9jAHbUKDICTO42AczgU87BgSeArsrUc+rW+Jik=;
 b=pdRcKBnQf47vsScAge13CPw4V0P11rURMxNBSxLyRcfAmZhlrMCb7OO9jd76cjoLbbTsWVzqb
 BJ9PojfzUq8A8S3AEIqA64OOaBgIq7jFIP5i7YMWoV4Ob59LSZV3Hs9
X-Developer-Key: i=kernel@lvkasz.us; a=ed25519;
 pk=QC8jK7n/1I5DKDJZLvjBgYuzA6b9N27+TADQB8+iFFA=

Add initial devicetree support for Samsung Galaxy A6
(codename: a6lte), an Exynos7870 device.

The display is handled via a simple-framebuffer set up by the
bootloader.

The Wi-Fi reset line is controlled by the mmc-pwrseq node only. Listing
the same GPIO again in the wifi node is not needed and triggers a
warning from the shared GPIO proxy, as well as a deferred probe of the
pwrseq.

Signed-off-by: Łukasz Lebiedziński <kernel@lvkasz.us>
---
 arch/arm64/boot/dts/exynos/Makefile             |   1 +
 arch/arm64/boot/dts/exynos/exynos7870-a6lte.dts | 558 ++++++++++++++++++++++++
 2 files changed, 559 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/Makefile b/arch/arm64/boot/dts/exynos/Makefile
index 7534b773d28f..0adfc11bfbde 100644
--- a/arch/arm64/boot/dts/exynos/Makefile
+++ b/arch/arm64/boot/dts/exynos/Makefile
@@ -8,6 +8,7 @@ dtb-$(CONFIG_ARCH_EXYNOS) += \
 	exynos5433-tm2e.dtb		\
 	exynos7-espresso.dtb		\
 	exynos7870-a2corelte.dtb	\
+	exynos7870-a6lte.dtb		\
 	exynos7870-j5y17lte.dtb		\
 	exynos7870-j6lte.dtb		\
 	exynos7870-j7xelte.dtb		\
diff --git a/arch/arm64/boot/dts/exynos/exynos7870-a6lte.dts b/arch/arm64/boot/dts/exynos/exynos7870-a6lte.dts
new file mode 100644
index 000000000000..915b8d818715
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/exynos7870-a6lte.dts
@@ -0,0 +1,558 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Samsung Galaxy A6 (a6lte) device tree source
+ *
+ * Copyright (c) 2018 Samsung Electronics Co., Ltd.
+ * Copyright (c) 2026 Łukasz Lebiedziński <kernel@lvkasz.us>
+ */
+
+/dts-v1/;
+#include "exynos7870.dtsi"
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+/ {
+	model = "Samsung Galaxy A6";
+	compatible = "samsung,a6lte", "samsung,exynos7870";
+	chassis-type = "handset";
+
+	aliases {
+		mmc0 = &mmc0;
+		mmc1 = &mmc1;
+		mmc2 = &mmc2;
+		serial0 = &serial0;
+		serial1 = &serial1;
+		serial2 = &serial2;
+	};
+
+	chosen {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <1>;
+
+		stdout-path = &serial2;
+
+		framebuffer@67000000 {
+			compatible = "simple-framebuffer";
+			reg = <0x0 0x67000000 (720 * 1480 * 4)>;
+			width = <720>;
+			height = <1480>;
+			stride = <(720 * 4)>;
+			format = "a8r8g8b8";
+		};
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+		label = "GPIO Keys";
+
+		pinctrl-0 = <&key_power &key_voldown &key_volup>;
+		pinctrl-names = "default";
+
+		key-power {
+			label = "Power Key";
+			gpios = <&gpa0 0 GPIO_ACTIVE_LOW>;
+			linux,code = <KEY_POWER>;
+		};
+
+		key-voldown {
+			label = "Volume Down Key";
+			gpios = <&gpa2 1 GPIO_ACTIVE_LOW>;
+			linux,code = <KEY_VOLUMEDOWN>;
+		};
+
+		key-volup {
+			label = "Volume Up Key";
+			gpios = <&gpa2 0 GPIO_ACTIVE_LOW>;
+			linux,code = <KEY_VOLUMEUP>;
+		};
+	};
+
+	memory@40000000 {
+		device_type = "memory";
+		reg = <0x0 0x40000000 0x3d800000>,
+		      <0x0 0x80000000 0x80000000>;
+	};
+
+	pwrseq_mmc1: pwrseq-mmc1 {
+		compatible = "mmc-pwrseq-simple";
+		reset-gpios = <&gpd3 6 GPIO_ACTIVE_LOW>;
+	};
+
+	/* mmc2: vmmc */
+	vdd_fixed_mmc2: regulator-fixed-mmc2 {
+		compatible = "regulator-fixed";
+		regulator-name = "vdd_fixed_mmc2";
+		regulator-max-microvolt = <2800000>;
+		regulator-min-microvolt = <2800000>;
+		gpio = <&gpc0 0 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <1>;
+
+		ramoops@46e00000 {
+			compatible = "ramoops";
+			reg = <0x0 0x46e00000 0x8000>;
+			console-size = <0x4000>;
+			pmsg-size = <0x4000>;
+		};
+
+		framebuffer@67000000 {
+			reg = <0x0 0x67000000 (720 * 1480 * 4)>;
+			no-map;
+		};
+	};
+
+	vibrator {
+		compatible = "regulator-haptic";
+		haptic-supply = <&vdd_ldo32>;
+		min-microvolt = <3300000>;
+		max-microvolt = <3300000>;
+	};
+};
+
+&gpu {
+	status = "okay";
+};
+
+&hsi2c0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	status = "okay";
+
+	pmic@66 {
+		compatible = "samsung,s2mpu05-pmic";
+		reg = <0x66>;
+		interrupt-parent = <&gpa0>;
+		interrupts = <2 IRQ_TYPE_LEVEL_LOW>;
+
+		pinctrl-0 = <&pmic_irq>;
+		pinctrl-names = "default";
+
+		regulators {
+			vdd_buck1: buck1 {
+				regulator-name = "vdd_buck1";
+				regulator-min-microvolt = <500000>;
+				regulator-max-microvolt = <1300000>;
+				regulator-ramp-delay = <12000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			vdd_buck2: buck2 {
+				regulator-name = "vdd_buck2";
+				regulator-min-microvolt = <500000>;
+				regulator-max-microvolt = <1300000>;
+				regulator-ramp-delay = <12000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			vdd_buck3: buck3 {
+				regulator-name = "vdd_buck3";
+				regulator-min-microvolt = <500000>;
+				regulator-max-microvolt = <1300000>;
+				regulator-ramp-delay = <12000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			vdd_buck4: buck4 {
+				regulator-name = "vdd_buck4";
+				regulator-min-microvolt = <1200000>;
+				regulator-max-microvolt = <1500000>;
+				regulator-ramp-delay = <12000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			vdd_buck5: buck5 {
+				regulator-name = "vdd_buck5";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <2100000>;
+				regulator-ramp-delay = <12000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			vdd_ldo1: ldo1 {
+				regulator-name = "vdd_ldo1";
+				regulator-min-microvolt = <650000>;
+				regulator-max-microvolt = <1350000>;
+				regulator-ramp-delay = <12000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			/* mmc2: vqmmc */
+			vdd_ldo2: ldo2 {
+				regulator-name = "vdd_ldo2";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <2800000>;
+				regulator-ramp-delay = <12000>;
+			};
+
+			vdd_ldo3: ldo3 {
+				regulator-name = "vdd_ldo3";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <2375000>;
+				regulator-ramp-delay = <12000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			vdd_ldo4: ldo4 {
+				regulator-name = "vdd_ldo4";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <1350000>;
+				regulator-ramp-delay = <12000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			vdd_ldo5: ldo5 {
+				regulator-name = "vdd_ldo5";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <1350000>;
+				regulator-ramp-delay = <12000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			vdd_ldo6: ldo6 {
+				regulator-name = "vdd_ldo6";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <1350000>;
+				regulator-ramp-delay = <12000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			vdd_ldo7: ldo7 {
+				regulator-name = "vdd_ldo7";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <2375000>;
+				regulator-ramp-delay = <12000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			/* usbdrd: vdd33 */
+			vdd_ldo8: ldo8 {
+				regulator-name = "vdd_ldo8";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <3375000>;
+				regulator-ramp-delay = <12000>;
+			};
+
+			vdd_ldo9: ldo9 {
+				regulator-name = "vdd_ldo9";
+				regulator-min-microvolt = <650000>;
+				regulator-max-microvolt = <1350000>;
+				regulator-ramp-delay = <12000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			vdd_ldo10: ldo10 {
+				regulator-name = "vdd_ldo10";
+				regulator-min-microvolt = <650000>;
+				regulator-max-microvolt = <1350000>;
+				regulator-ramp-delay = <12000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			vdd_ldo25: ldo25 {
+				regulator-name = "vdd_ldo25";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <2375000>;
+				regulator-ramp-delay = <12000>;
+			};
+
+			/* mmc0: vmmc */
+			vdd_ldo26: ldo26 {
+				regulator-name = "vdd_ldo26";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <3375000>;
+				regulator-ramp-delay = <12000>;
+			};
+
+			/* mmc0: vqmmc */
+			vdd_ldo27: ldo27 {
+				regulator-name = "vdd_ldo27";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <2375000>;
+				regulator-ramp-delay = <12000>;
+			};
+
+			vdd_ldo29: ldo29 {
+				regulator-name = "vdd_ldo29";
+				regulator-min-microvolt = <3000000>;
+				regulator-max-microvolt = <3000000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			vdd_ldo30: ldo30 {
+				regulator-name = "vdd_ldo30";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			vdd_ldo31: ldo31 {
+				regulator-name = "vdd_ldo31";
+				regulator-min-microvolt = <2800000>;
+				regulator-max-microvolt = <2800000>;
+				regulator-ramp-delay = <12000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			/* vibrator: haptic */
+			vdd_ldo32: ldo32 {
+				regulator-name = "vdd_ldo32";
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-ramp-delay = <12000>;
+			};
+
+			vdd_ldo33: ldo33 {
+				regulator-name = "vdd_ldo33";
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-ramp-delay = <12000>;
+			};
+
+			/* touchscreen: vcca */
+			vdd_ldo34: ldo34 {
+				regulator-name = "vdd_ldo34";
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+			};
+
+			/* touchscreen: vdd */
+			vdd_ldo35: ldo35 {
+				regulator-name = "vdd_ldo35";
+				regulator-min-microvolt = <2800000>;
+				regulator-max-microvolt = <2800000>;
+				regulator-ramp-delay = <12000>;
+				regulator-boot-on;
+			};
+		};
+	};
+};
+
+&i2c6 {
+	samsung,i2c-sda-delay = <100>;
+	samsung,i2c-max-bus-freq = <400000>;
+
+	status = "okay";
+
+	touchscreen@20 {
+		compatible = "zinitix,bt532";
+		reg = <0x20>;
+		interrupt-parent = <&gpa0>;
+		interrupts = <6 IRQ_TYPE_LEVEL_LOW>;
+
+		pinctrl-0 = <&touch_irq>;
+		pinctrl-names = "default";
+
+		touchscreen-size-x = <720>;
+		touchscreen-size-y = <1480>;
+
+		vcca-supply = <&vdd_ldo34>;
+		vdd-supply = <&vdd_ldo35>;
+	};
+};
+
+&mmc0 {
+	pinctrl-0 = <&sd0_clk &sd0_cmd &sd0_rdqs &sd0_bus1 &sd0_bus4 &sd0_bus8>;
+	pinctrl-names = "default";
+
+	vmmc-supply = <&vdd_ldo26>;
+	vqmmc-supply = <&vdd_ldo27>;
+
+	bus-width = <8>;
+	fifo-depth = <64>;
+	non-removable;
+
+	samsung,dw-mshc-ciu-div = <3>;
+	samsung,dw-mshc-sdr-timing = <0 4>;
+	samsung,dw-mshc-ddr-timing = <2 4>;
+
+	status = "okay";
+};
+
+&mmc1 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	pinctrl-0 = <&sd1_clk &sd1_cmd &sd1_bus1 &sd1_bus4>;
+	pinctrl-names = "default";
+
+	mmc-pwrseq = <&pwrseq_mmc1>;
+
+	bus-width = <4>;
+	fifo-depth = <64>;
+	non-removable;
+	cap-sd-highspeed;
+	cap-sdio-irq;
+
+	samsung,dw-mshc-ciu-div = <3>;
+	samsung,dw-mshc-sdr-timing = <0 3>;
+	samsung,dw-mshc-ddr-timing = <1 2>;
+
+	status = "okay";
+
+	wifi@1 {
+		compatible = "brcm,bcm43456-fmac", "brcm,bcm4329-fmac";
+		reg = <0x1>;
+		interrupt-parent = <&gpa2>;
+		interrupts = <2 IRQ_TYPE_LEVEL_LOW>;
+		interrupt-names = "host-wake";
+	};
+};
+
+&mmc2 {
+	pinctrl-0 = <&sd2_clk &sd2_cmd &sd2_bus1 &sd2_bus4 &dwmmc2_irq>;
+	pinctrl-names = "default";
+
+	vmmc-supply = <&vdd_fixed_mmc2>;
+	vqmmc-supply = <&vdd_ldo2>;
+
+	bus-width = <4>;
+	card-detect-delay = <200>;
+	fifo-depth = <64>;
+	samsung,dw-mshc-ciu-div = <3>;
+	samsung,dw-mshc-sdr-timing = <0 3>;
+	samsung,dw-mshc-ddr-timing = <1 2>;
+	sd-uhs-sdr50;
+	sd-uhs-sdr104;
+	broken-cd;
+	disable-wp;
+
+	status = "okay";
+};
+
+&oscclk {
+	clock-frequency = <26000000>;
+};
+
+&pinctrl_alive {
+	accel_irq: accel-irq-pins {
+		samsung,pins = "gpa2-3";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_EINT>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS5433_PIN_DRV_FAST_SR1>;
+	};
+
+	dwmmc2_irq: dwmmc2-irq-pins {
+		samsung,pins = "gpa0-1";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_EINT>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS5433_PIN_DRV_FAST_SR1>;
+	};
+
+	hall_irq: hall-irq-pins {
+		samsung,pins = "gpa1-3";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_EINT>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS5433_PIN_DRV_FAST_SR1>;
+	};
+
+	key_power: key-power-pins {
+		samsung,pins = "gpa0-0";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_EINT>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS5433_PIN_DRV_FAST_SR1>;
+	};
+
+	key_voldown: key-voldown-pins {
+		samsung,pins = "gpa2-1";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_EINT>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS5433_PIN_DRV_FAST_SR1>;
+	};
+
+	key_volup: key-volup-pins {
+		samsung,pins = "gpa2-0";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_EINT>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS5433_PIN_DRV_FAST_SR1>;
+	};
+
+	pmic_irq: pmic-irq-pins {
+		samsung,pins = "gpa0-2";
+		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
+		samsung,pin-drv = <EXYNOS5433_PIN_DRV_FAST_SR4>;
+	};
+
+	touch_irq: touch-irq-pins {
+		samsung,pins = "gpa0-6";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_EINT>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS5433_PIN_DRV_FAST_SR1>;
+	};
+
+	wlan_hostwake: wlan-hostwake-pins {
+		samsung,pins = "gpa2-2";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_OUTPUT>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
+	};
+};
+
+&pinctrl_top {
+	bt_enable: bt-enable-pins {
+		samsung,pins = "gpd4-0";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_OUTPUT>;
+		samsung,pin-con-pdn = <EXYNOS_PIN_PDN_PREV>;
+		samsung,pin-pud-pdn = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_DOWN>;
+	};
+
+	wlan_enable: wlan-enable-pins {
+		samsung,pins = "gpd3-6";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_OUTPUT>;
+		samsung,pin-con-pdn = <EXYNOS_PIN_PDN_PREV>;
+		samsung,pin-pud-pdn = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS5433_PIN_DRV_FAST_SR4>;
+		samsung,pin-val = <0>;
+	};
+};
+
+&serial1 {
+	status = "okay";
+
+	bluetooth {
+		compatible = "brcm,bcm4345c5";
+
+		pinctrl-0 = <&bt_btwake &bt_hostwake &bt_enable>;
+		pinctrl-names = "default";
+
+		device-wakeup-gpios = <&gpa1 2 GPIO_ACTIVE_HIGH>;
+		host-wakeup-gpios = <&gpa1 6 GPIO_ACTIVE_HIGH>;
+		shutdown-gpios = <&gpd4 0 GPIO_ACTIVE_HIGH>;
+
+		max-speed = <3000000>;
+	};
+};
+
+&serial2 {
+	status = "okay";
+};
+
+&usbdrd {
+	vdd33-supply = <&vdd_ldo8>;
+
+	status = "okay";
+};

-- 
2.56.1

