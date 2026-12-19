Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654973;
	b=Nk2fh2xyKXIhzQmwN+E0COmFPMcsKMIQD9HJlmV9IuslPp+l76skRBkXTs4J4sqQHeh1
	 7P8JhAfqbx6jOVwojGo5WwRKrJBDvSbyFeZFJekoT7kPzJ0bkcoKCkHLtG8QnxPig5Cmu
	 HvsDX3BmsG+KyaLff3JhnS+W6HwIPVO7hV3paOpKob3ClMtCBoqUrk1obSZT84NeWyeOB
	 xynd5mY8wu7zd+hiPMjvl5TF4QmJRbAl2cH/j7i7pJbpP6ck6SNSQCaKhN0MZ9BP/WNba
	 GAeXZzUN2T93jQWNTDcAiC/KcRvz9tdl9KfmyZS1vneYiMnD3r96ZRROSqMdWwhLfow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654973;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MMJk+tU6IzXD89FkZz0IJGnFbWTfwTje+JgDug7LH7I=;
	b=GrcAFXsmzYkDcShKkctBUTKEZUddquq3sA9hLa5xYEQ5WczvQVth90TFQ0GfYBSuPv3i
	 vz7wwFmi/KMxO+9XEZcIQM58ZSNvnIu1EUWn4ctDcrkvQJePoiVmY3PgTc80b88R2zqkX
	 EE7adDfrO20+Lhxrd+ChkSn1LxJO1aOeQ+daoudzz1Q/V92gg1D6umIIHlKF76nBwHEW7
	 be4+bTgrP3O8gaeBlngNHaITdpJTdmLU+qi5Wd6eHkjehSAnBb6Cne9bStFSBxTTEi6ot
	 YH1cdehX2hbgEy5jRCujusHB8p4mz3anfSrx++6Jv6n6PoettOAp/+g7KSe6v2Qh2kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lvkasz.us;
	spf=pass smtp.mailfrom=lvkasz.us;
	dkim=pass header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b="KLG6e/nF";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vkRHcaE+;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2F4606A32D
	for <linux-samsung-soc@vger.kernel.org>; Sat, 19 Dec 2026 04:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C2F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=KLG6e/nF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vkRHcaE+
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id D4244130024B
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 23:36:11 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 23:36:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lvkasz.us; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797654971;
	 x=1797658571; bh=MMJk+tU6IzXD89FkZz0IJGnFbWTfwTje+JgDug7LH7I=; b=
	KLG6e/nFu15ZZnojydm+RsNQcOv79A1N/r/4jwbgwzZAq6Q+u+2eRMhFWJacKKyz
	ePafslnW3sOSHkAY0wkKJx+T6S0XHBfWTh6dRa9QX09naWkXKTYK/1mtfvAd/FqM
	fgp27hPQCbAZfxs8V8jxWQK9nAbUX5fDwSB9OqXSCWZgIgsm5YebQ77wKLTYbn0A
	PBHKH6fnj4BWNy1dLkAl8wHbUk59MmMIoo2bMYoN8HsWhB2MI8/Vs4qr+4NTPOmc
	vUCwExdw2QJAPdMUUj4HZ0lGe3831P7XVq+NDJIjlvRIxkwnf2zSybNART1x3AY8
	kYrkSqYBbHvFLWP9oziKZg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797654971; x=
	1797658571; bh=MMJk+tU6IzXD89FkZz0IJGnFbWTfwTje+JgDug7LH7I=; b=v
	kRHcaE+1F+d9icZnEJTpZxkN/1cBui8yZdj5jNMkqSzTHYP0vI/rke3stfiZuYXO
	wBH2Eq54PQqx940ueDKLeoxr/clNoDup26wtneAIHY1eproNEiw8ALObscLfonh5
	vvR8So1/ZlG3hmGWhguQFUcIFJg7+UIMBH8wbhfWdsT6a/SedPjUvlaxTn1IdZ75
	+HaK4bCLzUjgcZnlZHgAxETWPbWfIs1PgejfO9P3ytzrQLHWp0t/lM1v5rsBpc26
	XgEsG27o0IId4DgVJCsnGkm5eguZflWxip/UoeqHakgXIfL8+uIhUi+dIT4P+4I/
	PTW7aYZ0A9Q9W6hbg8k+g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=lvkasz.us a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797654971; d=lvkasz.us;
	mf=PGtlcm5lbEBsdmthc3oudXM+;
	rt=PGxpbnV4LXNhbXN1bmctc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:jvjn9V52z3Oll6FFh+TQtbTP2nDBpENs/zNyTjHT6sUniuk
	U8QB8gjykUmAMEY2Dk/hEapV2ouPp0+VuW5hqpGZkeWCId5haOAMS2U3rLoAp1eo
	41sIwTC4i9BIwSRvzI710U7AHTlmys1E8Ajrk+/7uI+x2oBD7YIRT0Wui+rix3z+
	NWUjHZ0dNL4qI5AfV1RtiSjH//0ND0Z9AuzQkP2lsPUyKjPmkl4FJuIelPxAP76l
	NfI2Gega0xqQoLY84XBmWofBhfK66CU5CAGSK6hoS14kDAOhXPNAIwXerVwPykPh
	g+gpq7YQN3JOjkF3A8VTO+KUfWqXFjb+lPjbjKA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:YMWkKnSys2shXppEsVngUluFh6r4gse4HSXhdaPiITA=:tlD7BCXak8VMv8q040w+eM4OFEpQ1QxE46s9RLkigXs=;
X-ME-Sender: <xms:uwkma9NH13flUg0PIAuN6LDaN1W2QiUuwbjp5R7XD0dpPgiuJuVsUg>
    <xme:uwkma8WmleLD03_X99FDZ_uNK8fGXhi-qhfy6njaI3k2Bm0YvYVeVifWqgIqJ4kc_
    GGPzqk22un2ufjg_djgEY7yON3O11N2u5ydSytQWgMV5xu_MHAqEaQp>
X-ME-Received: <xmr:uwkmawuR5MNU3_22VBc8EJptQf52db8lQCmtcPukMfPlqqeMPqKk20WkvN3XX2xaFIIm5uSmAR1ko3-47hgi7tD0ho0l3ubl>
X-ME-Proxy-Cause: dmFkZTFPyiZGL1oS9VZ7O/tQLj8YL1P/4zifEdDipB5P38zpxRQplRw2H60PChXXm0Wka4
    MoW1NK3Ntb4kQZ2YpC4f4oompOpvGWmTCYblaUbax/A4DTYLx9YgJCF6m/lgDnNDfZxxpW
    QAyQcS1/MP+NrhZRYYjGP4KrOJWdlPvgWpQ2zfkhpKwwBgny5AvbNJ94adWVDNulOrDjW3
    8cSXzVaxBSS+g+ZjyYC0qlru8J25VcODbmOSBfy8NZac9K2FGIHwLvJJG99Nxb6TwOPnLS
    xVQwrFZjJIQFO7/k9V6FVlKzDKAyePNZ9MKqZJRnoQx0FFGd+hQXB+IBIWnt2tBPCmxYjE
    VzS7UHa6WngUwWVfn72OmYJEti3sHe5QNvpCxn+AHOPAsu332S5qrnZmreKWHczdFtMNC0
    Jd00FLkSdapu6+1OkgwDAXppggY5wVa+ilGRlDHUkf1fe/Nt4NzhBzcpgQIPSpsB9PAFrs
    sUgl1s8NQFxzva9xRtB+bvce94jxS7XOMrxCizXCsV8tW+2eY6DKGFz89wmztpefP0ePdf
    l/iiBboJDwr/QE3qJ3mMP4IDvuW75XmCSsrZCXsk8MC1mfLEnkZwUXZdSfgKfMsmfoKXQF
    daxI2t1GGzFfHZ8mMW8+JXFlNfdmhpkHxVs9KJueWWjNjrUEPIDFWChVFewQ
X-ME-Proxy: <xmx:uwkma324-omETjwegnF1BXHl_R6ctWQzeRCl1cxDlAM092Ld90gczA>
    <xmx:uwkmax57gydFSc99rNdC_rM1-wF3LXhBnuMK6yyyDBRtt9S45h4PCw>
    <xmx:uwkma-WDp5KxxQZF2Dxd5pXQcA3WCZ8FsraYlpSoHntonBdNEwFugw>
    <xmx:uwkma5jrGbOUopUsw1LGy-38s18SW6xtyY5c4IJOE84gIODUDeoAQg>
    <xmx:uwkma0EGMvbZHQqcEY92Ackn2Na7xE512a81Jp8-rkgB9tsmRFpHsV8a>
Feedback-ID: id3904a92:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 23:36:08 -0500 (EST)
From: =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
Date: Sat, 19 Dec 2026 05:35:33 +0100
Subject: [PATCH v2 2/2] arm64: dts: exynos: add initial support for Samsung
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
Message-Id: <20261219-a6lte-dts-v2-2-04e02f8673b3@lvkasz.us>
References: <20261219-a6lte-dts-v2-0-04e02f8673b3@lvkasz.us>
In-Reply-To: <20261219-a6lte-dts-v2-0-04e02f8673b3@lvkasz.us>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797654956; l=14238;
 i=kernel@lvkasz.us; s=20260902; h=from:subject:message-id;
 bh=tlD7BCXak8VMv8q040w+eM4OFEpQ1QxE46s9RLkigXs=;
 b=qaimJmyH+f22rLlZmauQIIuM3wb+AzvgQ0oaBuQPfcRvoelDbfMmUBQBSdWCCevjoytPJJK1N
 7CvGdRL58X7BE5BcLvtVQwEQCs6MGcGqGpdfxtC/keSpPAUZjfonnWu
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
 arch/arm64/boot/dts/exynos/exynos7870-a6lte.dts | 531 ++++++++++++++++++++++++
 2 files changed, 532 insertions(+)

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
index 000000000000..f9402265194b
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/exynos7870-a6lte.dts
@@ -0,0 +1,531 @@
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
+	dwmmc2_irq: dwmmc2-irq-pins {
+		samsung,pins = "gpa0-1";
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
+};
+
+&serial1 {
+	status = "okay";
+
+	bluetooth {
+		compatible = "brcm,bcm4345c5";
+
+		interrupt-parent = <&gpa1>;
+		interrupts = <6 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "host-wakeup";
+
+		pinctrl-0 = <&bt_btwake &bt_hostwake &bt_enable>;
+		pinctrl-names = "default";
+
+		device-wakeup-gpios = <&gpa1 2 GPIO_ACTIVE_HIGH>;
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

