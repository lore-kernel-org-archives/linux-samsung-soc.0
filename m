Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575837;
	b=eo52GkhYKeIiXm9wHLvrdYS4B/tLPeoYhIi+CD0XMW79XsvnJ9KCo6vyKTNWyiI/Em1+
	 3j041rx0T1F7lw+ya58J259z4sxAlgYbd+mjhunVzrmjZYxF6N3npqlz26fJ6hjDNB4Y3
	 cQwfGXRiwACS9wtidmdqQuwXOZ0rqf8gyNWYVH/2y+LoIkDSLhHuInyjxgOjWrpluU+Kt
	 +NU6MehWX6oweIw1WQhJRxmR6y3wOCQ36b+V5F1+lpEolrCQ2IIxddGjEmHVs5RO1GWSd
	 jyWjDFX2BpLoB4H6ueBtKKO2mAFiQIlSoTpfbuYJ945eA6NWEoQfEd3Uh6IU/yGnrSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UbJQudg941k0Lx+eLzG150+xOoxbd2HP+sPKQpXr2Ws=;
	b=a60GBR1KU4DyDVv+D1FEjmIidqhV+kdy064YFhTZ55okPFXPrML5bdlL7/98tYNGgwvU
	 jxZhtoCfIyFHV/fVAbYaMaRnOrFN0C8MWPM7LAxLDwxk33fOIYKXqJzNDcpJlyaw37ZBC
	 8nQDU3Sil0Rwp/Fl+Bhx0vIwEZODv8TAhuQuEZoD4wIk0ucsFLHoNOjTWpfLE+Sx/6ft1
	 BtkLmQbpWAy++H93+6QUITwmxMjHEp1MWRE6D1PH9HoP2BZLQwl9sD0iDnfoBdEI+3iOL
	 hixupuK2pXz0m6BMB9Mh4NF+4Oygx5ppUIo6ZTMt6K4Z6ljydokQQW+ncDc7xKoW8dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cw6F0bX+;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A5860A3837
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 20:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A5860A3837
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cw6F0bX+
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5624511ebc5so22129491cf.3
        for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 12:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575835; x=1799180635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UbJQudg941k0Lx+eLzG150+xOoxbd2HP+sPKQpXr2Ws=;
        b=cw6F0bX+AiYe1JuqLZO/wKVnnCgdth2/b1StS/mhc93vp/SaGxMMwvLYzRcPy2gLJp
         X2CD4sN5w7kJzaubrS8mzEcUz35xrDtgfHj074UuUCNQBVOVizcrstg9cZ8fsvN9Fxa/
         7Ota79Apqsh4r5PFGj1JnYDl3dBx4GG4AifnM8d5nzfH14hfP6Q6vgiGFFS9DGMe9LKB
         vxnkGKby/NAmr1hpSDF8v/XG9kMnjgGlgVqR7eaUuH/3I0itjeskMo7TYt6m1YUTyGtR
         6me2ioNt4pS1tKTlrQv5hhDgQ1yrfXCa/F6a4JUa/XcbMS6+FE2+fFxagP8MhRAY8g5v
         TE6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575835; x=1799180635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UbJQudg941k0Lx+eLzG150+xOoxbd2HP+sPKQpXr2Ws=;
        b=wZMnebbYT+kcGhp0ROgjAclMXRL0Jbnv1AJfseFOh3njujJFdsAtUIIAsieKQ7cQ0A
         CGBwrDV02znYsYupRLH1/d8NoZRpwk4WKwcO4rQPRN8cRRmpnIjOoPRFfQRvp/TFj9FY
         Jh0u9SrTSxcCTE4BbdgPw+oI26ms1YUUkgSgO0QHbUbnmsT5Tsu9TfLnqYPA5pCdfXJf
         joQu0tvp69BfLautcgwECtYqmoWhYoenOZj5VkuC/hNvIR6Hoxh3D6B5cAqUg9XS5DhN
         C3gZ2a3oBqc33QvQF9b/sbAM4FPtZ42rt3BJeBcUAnz1fmuzki2gKVmehtfPOIOCXspY
         yEeQ==
X-Forwarded-Encrypted: i=1; AL+hErEADMq9K9nEtMu/CGot+eYfzGTWOctiOaBPY2DVNV2+kehy7nUWHWCGAdNbTbAmA2gNGxr8EHGWTbyfo8Uvh+R6fg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDjiPgVT7x9AUEqVRDZN/buhb6vpLtD3kLFLl5fOGouraitMDz
	qceXeaOWRqlAfUOFQP1S6MUz6Io3xicoGnj8ASymdZkOvCM2FpS365OB
X-Gm-Gg: AZFdTZcmI0VsHmBAriKNdb2nufq1VFR76pXQsviS+ZDFtoqix/Mb5L/zVbn6LdihCTQ
	F3Laf4MfnkG3w6x2ZdemjbPffxZZEq9mj7M2g97KOlGlSDaRRxhf/bQdav/fS6qlUA8rC7/EBMl
	3bccM1asoZFFHSsSixrqgDBIBXzFZkYLtp8126jvYDuOu5bwhZdEYfwIP2LAqOJMVy/8aZEe13b
	UmCY7HOTN/KYyD/zGQICzlb0/IQGqzFFDUxPk8jGtvOyam8W0EyZEvxP3JifpTpbPJnd+AJEhKZ
	GvTt9TlH/m7ivNAHFucytF6V4KcoskQuaU6CWZTmx7ap6K0BleJZFPLeQQ1JH0vKAKr/lIiqCUN
	RSX+IcevIjWdU4s2fR/0vLgJTVXZcQbAl7t9NWHA2zDz9l5fLfcDo0lo3Xb7mB2mfqB1xkiWEIF
	ZTB/2Xpiod3+crJrJPy0mEu2DInm/6eG4VymAlDoClMm+DRGAh6RWWwd3ePPSNOc6eG+jDAR9pR
	8oHOq0r7fiTZZRTVskCGggyl8gd+j7Jlj/iPMLjwM6DerwXTQIL/8/4zDJs7Jby0kSRWQ9ZcAOA
	txuvkFDfbnD9wiy31tXpd/2C0Fw6qtK8mBXN/5S679oZRztQpfwi7h554MaTWJ9+b7oBUOfsEhe
	aCor0fYTL1RhYCHNTpum5tBTqAVoctESQpz2h776FQ8PJHEK2Yqc1xms5ko4M
X-Received: by 2002:ac8:598b:0:b0:560:83da:8177 with SMTP id d75a77b69052e-5608f42edf8mr416868431cf.9.1798575834900;
        Tue, 29 Dec 2026 12:23:54 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:54 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 12/12] arm64: dts: exynos: google: Add initial Pixel 9 family board support
Date: Tue, 29 Dec 2026 15:19:55 -0500
Message-ID: <20261229201955.731569-13-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Describe the memory, the boot framebuffer and the power and volume keys of
the five Pixel 9 boards, and enable both watchdogs with a timeout of 30
seconds. The first 8 GiB of memory are common to all boards, and all but
the Pixel 9a add further banks. The bootloader requires the empty bootargs
property.

The framebuffer depends on the bootloader leaving automatic refresh enabled
on the display controller.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 arch/arm64/boot/dts/exynos/google/Makefile    |   7 +-
 .../boot/dts/exynos/google/gs401-caiman.dts   |  50 +++++++
 .../boot/dts/exynos/google/gs401-comet.dts    |  50 +++++++
 .../boot/dts/exynos/google/gs401-komodo.dts   |  50 +++++++
 .../dts/exynos/google/gs401-pixel-common.dtsi | 126 ++++++++++++++++++
 .../boot/dts/exynos/google/gs401-tegu.dts     |  30 +++++
 .../boot/dts/exynos/google/gs401-tokay.dts    |  40 ++++++
 7 files changed, 352 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-comet.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tokay.dts

diff --git a/arch/arm64/boot/dts/exynos/google/Makefile b/arch/arm64/boot/dts/exynos/google/Makefile
index 7385f82b03c9..0ba5d7262183 100644
--- a/arch/arm64/boot/dts/exynos/google/Makefile
+++ b/arch/arm64/boot/dts/exynos/google/Makefile
@@ -2,4 +2,9 @@
 
 dtb-$(CONFIG_ARCH_EXYNOS) += \
 	gs101-oriole.dtb \
-	gs101-raven.dtb
+	gs101-raven.dtb \
+	gs401-caiman.dtb \
+	gs401-comet.dtb \
+	gs401-komodo.dtb \
+	gs401-tegu.dtb \
+	gs401-tokay.dtb
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-caiman.dts b/arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
new file mode 100644
index 000000000000..d42dd8623ad6
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
@@ -0,0 +1,50 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Caiman Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Caiman";
+	compatible = "google,gs401-caiman", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+
+	memory@b00000000 {
+		device_type = "memory";
+		reg = <0xb 0x00000000 0x80000000>;
+	};
+
+	memory@b80000000 {
+		device_type = "memory";
+		reg = <0xb 0x80000000 0x60f83000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1280 * 2856 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1280>;
+	height = <2856>;
+	stride = <(1280 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-comet.dts b/arch/arm64/boot/dts/exynos/google/gs401-comet.dts
new file mode 100644
index 000000000000..fcac61d5caa9
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-comet.dts
@@ -0,0 +1,50 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Comet Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Comet";
+	compatible = "google,gs401-comet", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+
+	memory@b00000000 {
+		device_type = "memory";
+		reg = <0xb 0x00000000 0x80000000>;
+	};
+
+	memory@b80000000 {
+		device_type = "memory";
+		reg = <0xb 0x80000000 0x60f83000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (2076 * 2152 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <2076>;
+	height = <2152>;
+	stride = <(2076 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-komodo.dts b/arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
new file mode 100644
index 000000000000..badda2c933f1
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
@@ -0,0 +1,50 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Komodo Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Komodo";
+	compatible = "google,gs401-komodo", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+
+	memory@b00000000 {
+		device_type = "memory";
+		reg = <0xb 0x00000000 0x80000000>;
+	};
+
+	memory@b80000000 {
+		device_type = "memory";
+		reg = <0xb 0x80000000 0x60f83000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1344 * 2992 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1344>;
+	height = <2992>;
+	stride = <(1344 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi b/arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
new file mode 100644
index 000000000000..0ae0f4a72e16
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
@@ -0,0 +1,126 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Device Tree nodes common for all GS401-based Pixel phones
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include "gs401-pinctrl.h"
+#include "gs401.dtsi"
+
+/ {
+	chosen {
+		/* Required by the bootloader. */
+		bootargs = "";
+
+		framebuffer0: framebuffer-0 {
+			compatible = "simple-framebuffer";
+			memory-region = <&cont_splash_mem>;
+			format = "a8r8g8b8";
+
+			status = "disabled";
+		};
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+		pinctrl-0 = <&key_power>, <&key_voldown>, <&key_volup>;
+		pinctrl-names = "default";
+
+		button-power {
+			label = "KEY_POWER";
+			gpios = <&gpa4 0 GPIO_ACTIVE_LOW>;
+			wakeup-source;
+			linux,code = <KEY_POWER>;
+		};
+
+		button-vol-down {
+			label = "KEY_VOLUMEDOWN";
+			gpios = <&gpa4 1 GPIO_ACTIVE_LOW>;
+			wakeup-source;
+			linux,code = <KEY_VOLUMEDOWN>;
+		};
+
+		button-vol-up {
+			label = "KEY_VOLUMEUP";
+			gpios = <&gpa6 2 GPIO_ACTIVE_LOW>;
+			wakeup-source;
+			linux,code = <KEY_VOLUMEUP>;
+		};
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x0 0x80000000 0x80000000>;
+	};
+
+	memory@880000000 {
+		device_type = "memory";
+		reg = <0x8 0x80000000 0x80000000>;
+	};
+
+	memory@900000000 {
+		device_type = "memory";
+		reg = <0x9 0x00000000 0x80000000>;
+	};
+
+	memory@980000000 {
+		device_type = "memory";
+		reg = <0x9 0x80000000 0x80000000>;
+	};
+
+	reserved-memory {
+		cont_splash_mem: splash@fac00000 {
+			reg = <0x0 0xfac00000 0x0>;
+			no-map;
+
+			status = "disabled";
+		};
+	};
+};
+
+&ext_24_5m {
+	clock-frequency = <24576000>;
+};
+
+&ext_200m {
+	clock-frequency = <200000000>;
+};
+
+&pinctrl_gpio_alive {
+	key_power: key-power-pins {
+		samsung,pins = "gpa4-0";
+		samsung,pin-function = <GS401_PIN_FUNC_EINT>;
+		samsung,pin-pud = <GS401_PIN_PULL_UP>;
+		samsung,pin-drv = <GS401_PIN_DRV_2_5_MA>;
+	};
+
+	key_voldown: key-voldown-pins {
+		samsung,pins = "gpa4-1";
+		samsung,pin-function = <GS401_PIN_FUNC_EINT>;
+		samsung,pin-pud = <GS401_PIN_PULL_NONE>;
+		samsung,pin-drv = <GS401_PIN_DRV_2_5_MA>;
+	};
+
+	key_volup: key-volup-pins {
+		samsung,pins = "gpa6-2";
+		samsung,pin-function = <GS401_PIN_FUNC_EINT>;
+		samsung,pin-pud = <GS401_PIN_PULL_NONE>;
+		samsung,pin-drv = <GS401_PIN_DRV_2_5_MA>;
+	};
+};
+
+&watchdog_cl0 {
+	timeout-sec = <30>;
+
+	status = "okay";
+};
+
+&watchdog_cl1 {
+	timeout-sec = <30>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-tegu.dts b/arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
new file mode 100644
index 000000000000..2868a9f9ea4e
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Tegu Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Tegu";
+	compatible = "google,gs401-tegu", "google,gs401";
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1080 * 2424 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1080>;
+	height = <2424>;
+	stride = <(1080 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-tokay.dts b/arch/arm64/boot/dts/exynos/google/gs401-tokay.dts
new file mode 100644
index 000000000000..81c0ecd42e32
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-tokay.dts
@@ -0,0 +1,40 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Tokay Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Tokay";
+	compatible = "google,gs401-tokay", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1080 * 2424 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1080>;
+	height = <2424>;
+	stride = <(1080 * 4)>;
+
+	status = "okay";
+};
-- 
2.98.0

