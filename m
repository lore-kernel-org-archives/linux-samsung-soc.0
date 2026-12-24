Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.180.250.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124853;
	b=HOsz1IclyJRkwcL3kigSN4WUo2XnTQ9glr0upivlxAfGlGDea5KFaWtXzE7jix34TvTn
	 3TfMgZNk8UsrisDKHdtvgiMm9Xf+TzpPtSMCL/3p67O+CbuBxgFRbTciEKW0Pp4AxGy9D
	 WUBx6RKWE001VADo7nroCRT9LSC4zC4YD5Adz1eOQGGA8A2uNagcs+ggVrhsI+dJ4RSv2
	 TcAH3ktP2BWcZXVAduvvSkAPSd09Dhjkc1oXRFFTBRn+oRS57WmwXOWOhZ8MssUtmeybh
	 zX/eAhMQw1HUMbeMGYRxakXf0CwKOTd3ztn0tgp7AjalI3O6wImPQhRnsUlnlf8WKzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124853;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=uh5ZHR4EZqJ3ipZKKAHJx46k3UzABjy0xYkeNV7zACI=;
	b=Iae5DgIfrZ56kR8wvI6eacvtuvhGR4khrsaMqM2/SJds8ehcSRcT8wzJfPWJn9E4kqgg
	 nPwHtlBk4+b0iOLz30zMWsaDODHvIhIzHoKPTIer1VkYaw7Z90C05xu49ZOieDF5hHuxb
	 p6aYebtZ5qwq7HKdieDFZOKRtyyAwuj9klBJO/Xkha3oQ8FYf2WXe47JUbOFthWX36zC8
	 EbLjDAksKJoEQtfr9F4qHrhNZOZI/5YZ7XzdKLigi20Zr6lZnRQOmQtENUMmSwSdcMTY9
	 +H+qyNW/Vg9GtkRq8njyYWXCNvh4C8xcx2j8zn4+ZjR4xNQWwmxRMIq6ANDcb3py7tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyl.ro;
	spf=pass smtp.mailfrom=nyl.ro;
	dkim=pass header.d=nyl.ro header.i=@nyl.ro header.a=rsa-sha256 header.s=default header.b=YCe5eBAF;
	arc=none smtp.remote-ip=81.180.250.69
Received: from nyl.ro (nyl.ro [81.180.250.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C9E606A33A;
	Thu, 24 Dec 2026 15:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C9E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyl.ro
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyl.ro
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyl.ro header.i=@nyl.ro header.a=rsa-sha256 header.s=default header.b=YCe5eBAF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nyl.ro;
	s=default; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=uh5ZHR4EZqJ3ipZKKAHJx46k3UzABjy0xYkeNV7zACI=; b=YCe5eBAFdTCnmBID3B1SzCjURR
	G9UOZJ75AAtUhhRDq7NPYouNN/ceEJZgszy5XNs5dYRUiVGzWj1d3l6+9zPXIEpO+LCM3wHgXotpJ
	7gQlSwPF2bek/VPuNQW19zhwq/S/NTEYJ+M0Mzdf+h3KEQy5S5bDvHtvf4Hlmjkws6ul3dO1PRidE
	KeQvIx5Rs3H3Gzxwz5WZyrm3Z8yaiuMpYBM5jNE59/LspdQVpnYlqqHf6W/3Mkne/CJzrLz4vApxO
	SFRT86qNo/hBmtsz4Nt+9jWz5joa4dc8POpXQHTm4PH2XIfLl2xMyVrfnJlmd4IyDAkNMMIUdwReQ
	LaoDblyw==;
Received: from [82.76.49.101] (port=54990 helo=arch-legion)
	by srv.nyl.ro with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <me@nyl.ro>)
	id 1xgkPf-0000000C5PV-3LKh;
	Thu, 24 Dec 2026 17:07:26 +0200
From: Nitescu Ion Laurentiu <me@nyl.ro>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Tomasz Figa <tomasz.figa@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nitescu Ion Laurentiu <me@nyl.ro>
Subject: [PATCH 6/6] arm64: dts: exynos: add initial support for Samsung Galaxy S24 (e1s)
Date: Thu, 24 Dec 2026 17:06:51 +0200
Message-ID: <423c6a9aa4b17cb3301592fd7c969994cf03722f.1798121855.git.me@nyl.ro>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798121855.git.me@nyl.ro>
References: <cover.1798121855.git.me@nyl.ro>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - srv.nyl.ro
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - nyl.ro
X-Get-Message-Sender-Via: srv.nyl.ro: authenticated_id: me@nyl.ro
X-Authenticated-Sender: srv.nyl.ro: me@nyl.ro
X-Source: 
X-Source-Args: 
X-Source-Dir: 

Add minimal board device tree for the Samsung Galaxy S24 (SM-S921B,
e1s) with memory layout, firmware reserved-memory regions, ramoops,
simple-framebuffer, and gpio-keys (Volume Up and Hall sensor).

Signed-off-by: Nitescu Ion Laurentiu <me@nyl.ro>
---
 arch/arm64/boot/dts/exynos/Makefile           |   1 +
 arch/arm64/boot/dts/exynos/exynos2400-e1s.dts | 198 ++++++++++++++++++
 2 files changed, 199 insertions(+)
 create mode 100644 arch/arm64/boot/dts/exynos/exynos2400-e1s.dts

diff --git a/arch/arm64/boot/dts/exynos/Makefile b/arch/arm64/boot/dts/exynos/Makefile
index dec4273fa517..e85032198457 100644
--- a/arch/arm64/boot/dts/exynos/Makefile
+++ b/arch/arm64/boot/dts/exynos/Makefile
@@ -4,6 +4,7 @@ subdir-y += google
 
 dtb-$(CONFIG_ARCH_EXYNOS) += \
 	exynos2200-g0s.dtb		\
+	exynos2400-e1s.dtb		\
 	exynos5433-tm2.dtb		\
 	exynos5433-tm2e.dtb		\
 	exynos7-espresso.dtb		\
diff --git a/arch/arm64/boot/dts/exynos/exynos2400-e1s.dts b/arch/arm64/boot/dts/exynos/exynos2400-e1s.dts
new file mode 100644
index 000000000000..43b123741167
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/exynos2400-e1s.dts
@@ -0,0 +1,198 @@
+// SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause
+/*
+ * Samsung Galaxy S24 (e1s/SM-S921B) device tree source
+ *
+ * Copyright (c) 2026, Nitescu Ion Laurentiu <me@nyl.ro>
+ */
+
+/dts-v1/;
+#include "exynos2400.dtsi"
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+
+/ {
+	model = "Samsung Galaxy S24 (SM-S921B)";
+	compatible = "samsung,e1s", "samsung,exynos2400";
+	chassis-type = "handset";
+
+	chosen {
+		framebuffer: framebuffer {
+			compatible = "simple-framebuffer";
+			memory-region = <&cont_splash_mem>;
+			width = <1080>;
+			height = <2340>;
+			stride = <(1080 * 4)>;
+			format = "a8r8g8b8";
+		};
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+
+		pinctrl-0 = <&key_volup &hall_irq>;
+		pinctrl-names = "default";
+
+		hall-key {
+			label = "Hall Sensor";
+			gpios = <&gpa1 3 GPIO_ACTIVE_LOW>;
+			debounce-interval = <50>;
+			linux,code = <SW_LID>;
+			linux,input-type = <EV_SW>;
+		};
+
+		volup-key {
+			label = "Volume Up";
+			gpios = <&gpa3 0 GPIO_ACTIVE_LOW>;
+			wakeup-source;
+			linux,code = <KEY_VOLUMEUP>;
+		};
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x0 0x80000000 0x36900000>,
+		      <0x0 0xc0400000 0x02400000>,
+		      <0x0 0xc2b00000 0x1d500000>,
+		      <0x0 0xe0100000 0x1ff00000>,
+		      <0x8 0x80000000 0x80000000>,
+		      <0x9 0x00000000 0x80000000>,
+		      <0x9 0x80000000 0x80000000>;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <1>;
+
+		tz_reserved_8b4: memory@8b400000 {
+			reg = <0x0 0x8b400000 0x4800000>;
+			no-map;
+		};
+
+		sgpu_rmem: memory@8ff00000 {
+			reg = <0x0 0x8ff00000 0xe0000>;
+			no-map;
+		};
+
+		sec_debug_next: ramoops@91200000 {
+			compatible = "ramoops";
+			reg = <0x0 0x91200000 0x200000>;
+			record-size = <0x40000>;
+			console-size = <0x40000>;
+			ftrace-size = <0x40000>;
+			pmsg-size = <0x40000>;
+			no-map;
+		};
+
+		el2_code: memory@c1400000 {
+			reg = <0x0 0xc1400000 0x200000>;
+			no-map;
+		};
+
+		seclog_mem: memory@c3000000 {
+			reg = <0x0 0xc3000000 0xa0000>;
+			no-map;
+		};
+
+		s2mpu_table: memory@c5000000 {
+			reg = <0x0 0xc5000000 0x1190000>;
+			no-map;
+		};
+
+		tz_reserved_dad: memory@dadb0000 {
+			reg = <0x0 0xdadb0000 0x5250000>;
+			no-map;
+		};
+
+		tz_reserved_e7c: memory@e7cae000 {
+			reg = <0x0 0xe7cae000 0x350000>;
+			no-map;
+		};
+
+		teegris_rmem: memory@ed310000 {
+			reg = <0x0 0xed310000 0x2000>;
+			no-map;
+		};
+
+		tz_reserved_f74: memory@f7400000 {
+			reg = <0x0 0xf7400000 0x2e00000>;
+			no-map;
+		};
+
+		cont_splash_mem: framebuffer@fa200000 {
+			reg = <0x0 0xfa200000 (1080 * 2340 * 4)>;
+			no-map;
+		};
+
+		tz_reserved_fab: memory@faba4000 {
+			reg = <0x0 0xfaba4000 0x145c000>;
+			no-map;
+		};
+
+		header: memory@fc900000 {
+			reg = <0x0 0xfc900000 0x10000>;
+			no-map;
+		};
+
+		debug_kinfo_reserved: memory@fc910000 {
+			reg = <0x0 0xfc910000 0x1000>;
+			no-map;
+		};
+
+		tz_reserved_fec: memory@fec00000 {
+			reg = <0x0 0xfec00000 0x1000000>;
+			no-map;
+		};
+
+		tz_reserved_ffe: memory@ffe50000 {
+			reg = <0x0 0xffe50000 0x190000>;
+			no-map;
+		};
+
+		log_itmon: memory@fffe0000 {
+			reg = <0x0 0xfffe0000 0x20000>;
+			no-map;
+		};
+
+		cp_rmem: memory@880000000 {
+			reg = <0x8 0x80000000 0xd800000>;
+			no-map;
+		};
+
+		abox_rmem: memory@88d800000 {
+			reg = <0x8 0x8d800000 0x2800000>;
+			no-map;
+		};
+
+		cp_rmem1: memory@890000000 {
+			reg = <0x8 0x90000000 0x1ff00000>;
+			no-map;
+		};
+
+		gnss_rmem: memory@8aff00000 {
+			reg = <0x8 0xaff00000 0x600000>;
+			no-map;
+		};
+
+		el2_reserved: memory@999cd0000 {
+			reg = <0x9 0x99cd0000 0x66330000>;
+			no-map;
+		};
+	};
+};
+
+&pinctrl_alive {
+	hall_irq: hall-irq-pins {
+		samsung,pins = "gpa1-3";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_EINT>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS7_PIN_DRV_LV4>;
+	};
+
+	key_volup: key-volup-pins {
+		samsung,pins = "gpa3-0";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_EINT>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
+		samsung,pin-drv = <EXYNOS7_PIN_DRV_LV4>;
+	};
+};
-- 
2.56.1

