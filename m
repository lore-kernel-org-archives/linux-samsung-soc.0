Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797883742;
	b=QeLtjC4noLay9okdv3aQ5nVBaNjU9Zr+cCeZxPC2W0xCjHjUcgnAf2Bn031KkN30V4UP
	 a+XIDXo4C/piPP7bCKKOLHlIhsLSp2GzyGCAeWX2vFbNB5/Ma4w3IW1jZduxhOjWbgJ1I
	 jTSB5WmIf8NObSGa6njnN9nLxkcMPeQiNQUmnhUBk8qhj3qvBnZbtZY3I11JQo7nbML36
	 it/j18iW7p99ozT4JlgE0Jo5WWtXUEP2HoVQFdt+Xe5yVMRgv1D8DjTiZONP4ApK6IGJb
	 bC4qbGplw6Wf1WwZKdsXL5fYiyVM14HCwFdw8ajBqWHX8zAuuQONUqAGZpuPbmLGGfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883742;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ehd3X45KqXO0V78BegEBr7iTeExQDdhj4FR0sY9TVVw=;
	b=2vGM0VdAgNQL/nDaPPY1SlfZaQ/kQLkh2vRIQ0V1lOpcPPlXVHRYnrpEkGfEFkQlrfwC
	 oTSa42MeNHwq3O4tOrxGBTpaJDQ7nZnVZSy5lfi3UDJzsQll32V8aetINfy+WyulQ2OU/
	 6bgmeFmtlK1/8xJA+aLMqy5/ztnrJPL29X2Ub56jdyjV+fAvS8FbGlsQRH34nME5UBtBn
	 zTfTFXJ4ghORBCfHxKt/n7TQE3G5kLhgyo/qVdo09TMzvkQYG2TeqWPxfgERMWuKQbXmR
	 pabzXFTZ4BTKzr4+8dlN6xNy1ZmKcCRd5aD2X7bw2SJjHZKbILm+B5Zm/09Y7Ox+vYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KwwMn8/b";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACB3606A690;
	Mon, 21 Dec 2026 20:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwwMn8/b
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797883742;
	b=dOcje1diAPiLUQVVVBVaf4XBoi1Ulrn0fGv0DNbtf7Nv1FYhNkBrX9DZ+/lPLBW4ep7I
	 FFtQTuKG0VkG/dWmm8hjofX6l2JBIpa4ETue7Omspq+teqYDXIC11U7M614IIVocYiooH
	 Q7J7gT8T7dYDxJVs89Cx7U4I8g7mcjBaOAhh+7hZKMbFy/KfGnfC/QVND2Nj3Z/BzgSRz
	 53p31U95cRSve25G5tyc5h1YbXW2k5AllNlYDWt9czyQXcVZEXpo6TF49F5Me7iTdDziB
	 4AlUfblF0iviEa5WtK4GwqrGSXcfcBf5ap9Uc5hUOzwpDSCdNSTN6Cw2m3FyoLec6Ug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797883742;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ehd3X45KqXO0V78BegEBr7iTeExQDdhj4FR0sY9TVVw=;
	b=QoYJR4abzH/EpVB/J4SwHzDcfchke5ZNwQXLGCNQ/Zft1VAMsoWlFtpSMj063DXb42s2
	 jYlXUtpSHgL9SdXuHuGOp08Qz4b1EBZK/LA8NnypatgJZEn3lmpqKcPE4t3ps5C8NeWFm
	 BXZ9LEZqt9g7mUq4mcs4JdsrnLGZY4aaqHvDKVubTQPdBKvwD+qaX9UIyrdJDLEtaXBBz
	 YZd0evyd5BrPgxx9cqaAHWgC55xxxklB2CoKy3fdpphUwITeCfowIULafmw1+RxKLlgnY
	 dHI7HhJwezSj7UwRH8yzRrX58YNHt2NGPYIjfEBXw3PM9t2xJs4yyvOdYh2Olp3qIWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D55CA1F000E4;
	Mon, 21 Dec 2026 20:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883742;
	bh=ehd3X45KqXO0V78BegEBr7iTeExQDdhj4FR0sY9TVVw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KwwMn8/biwBW2CXTv+zuapSzcnKVhpHpWMZ/Ez7XPJzwrFJJ0nW7jqRQOFVQN/InE
	 T+sICLhJTvlCQ3PS32hjY+LNlq5UBXyBxNsT9K/0VN6KZmPFlve2xSNMQrCbXdN8fC
	 8h1w2Sgfw64BnszHne1vCjjwvb+VLt0f5XgbwJlZf8Q7vex2SEr5zOAVgy/pKFYB/u
	 UNnAUVNtTCz8WLiPAO0I7Co69Nx+bx6nCidrGw2poD5S90qb5KJjZQzWcEyFlB5QEZ
	 lN+fHZH9ZCnoPoPXSmCBELN+TtLZ8dJ96qaE/Ip51CesNxvkkGOQj/68pARymq7/nX
	 XjZNNMx256M7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5CE6F56447;
	Mon, 21 Dec 2026 20:09:01 +0000 (UTC)
From: Aiden Isik via B4 Relay <devnull+aidenisik.member.fsf.org@kernel.org>
Date: Mon, 21 Dec 2026 20:08:58 +0000
Subject: [PATCH v4 4/5] arm64: dts: exynos: Add initial support for
 Exynos5515 SoC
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
Message-Id: <20261221-for-next-lucky7-v4-4-53db140646c2@member.fsf.org>
References: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
In-Reply-To: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aiden Isik <aidenisik@member.fsf.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5895;
 i=aidenisik@member.fsf.org; h=from:subject:message-id;
 bh=/M5wVzQQp/sS9rm8Ukg9zCIfSmPDB+Dbw1lVKJtz5Q4=;
 b=owEBiQJ2/ZANAwAIAUknAbLEetfrAcsmYgBrKYdbN3/s5w5C4vyU0BB9aks78hl9Tek52xLvn
 Ec5bsBiMsiJAk8EAAEIADkWIQSDy8UkXGpc3JNbEaVJJwGyxHrX6wUCaymHWxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQSScBssR61+sktxAAjX7jD5sVxMe9Zj0I8zpqhLC2Fj0anR2
 4jr8RECzFseAD2Vg2mmWXG03rrUpXEwYT5Z/dtxgay9A7BaihIHsgb02ZrcU9GnqvD7H3Wc16bd
 w8gvlwBnOoqv5xQWX9z5kYuAoOVOlozXWRQcOOZdp9R+ZEtiRtL5Nd1ar3p6AjLyCQRBf3Bm8fp
 25BkYET5LfsBzss1rZSWVF1mQDYJtvCvJAAQvenL2q89fTO1Bx3/kl4mDnaNNFpHKpMoYUFhSAA
 3/SQ17qOo4gc2gQ62JFkoUWSJpVzi3HCjOxZUVA/CsClAzhqT44m26xuA6K41HbI4l9C7PjHKvl
 R+T+RA105eK0hcVEs7vAo7KsoAo6W8cysSOA2ZoaO+DQoCpDfljCea3vjbaFeB+0Db0xFeORluH
 CVkLL0fG9JCp8iG2JIj6H9yjwtDbF+otDDD2U2m+BrEsxYyBVfkRnrHZ2Tm06dJlY1Aq5RfQQ6M
 0PI7CslU3lsWA6eYEaiDoww/5TnBzpHH7HZemGYxjsZyzgZio2+PjJyRh3YP2mMOg//itF54aB/
 QXOXJVv5JaMv78w/L/RdIQvC7oNMqIaZmICEqhhMXiD/TBss7LHxamly+Rfl8119/kd5faC7Riq
 7OeMC6wh1ILu48e9IGeHJc7QXjMFTtBAFWI+kI9W+sGRSg8xMIJk=
X-Developer-Key: i=aidenisik@member.fsf.org; a=openpgp;
 fpr=83CBC5245C6A5CDC935B11A5492701B2C47AD7EB
X-Endpoint-Received: by B4 Relay for aidenisik@member.fsf.org/default with
 auth_id=956
X-Original-From: Aiden Isik <aidenisik@member.fsf.org>
Reply-To: aidenisik@member.fsf.org
Content-Transfer-Encoding: 7bit

From: Aiden Isik <aidenisik@member.fsf.org>

The Exynos5515 is an ARMv8 wearable SoC, used in the following devices:
- Samsung Galaxy Watch 4 (SM-R860/SM-R865/SM-R870/SM-R875)
- Samsung Galaxy Watch 4 Classic (SM-R880/SM-R885/SM-R890/SM-R895)
- Samsung Galaxy Watch FE (SM-R861/SM-R866)
- Samsung Galaxy Watch 5 (SM-R900/SM-R905/SM-R910/SM-R915)
- Samsung Galaxy Watch 5 Pro (SM-R920/SM-R925)
- Samsung Galaxy Watch 6 (SM-R930/SM-R935/SM-R940/SM-R945)
- Samsung Galaxy Watch 6 Classic (SM-R950/SM-R955/SM-R960/SM-R965)

Add the following support for this SoC:
- Both Cortex-A55 cores
- ChipID
- Generic timer
- CMU_TOP, CMU_PERI, and CMU_FSYS clock management units

The devices using this SoC suffer from the same issue as many other
Samsung devices, where the stock bootloader does not configure CNTFRQ_EL0.
To mitigate this, the correct frequency is hardcoded in the timer node.

The VGIC maintenance interrupt on this SoC is also unavailable.

Signed-off-by: Aiden Isik <aidenisik@member.fsf.org>
---
 arch/arm64/boot/dts/exynos/exynos5515.dtsi | 178 +++++++++++++++++++++++++++++
 1 file changed, 178 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/exynos5515.dtsi b/arch/arm64/boot/dts/exynos/exynos5515.dtsi
new file mode 100644
index 000000000000..ea70a45bfa50
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/exynos5515.dtsi
@@ -0,0 +1,178 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Samsung Exynos 5515 SoC device tree source
+ *
+ * Copyright (c) 2026 Aiden Isik <aidenisik+git@member.fsf.org>
+ */
+
+#include <dt-bindings/clock/samsung,exynos5515-cmu.h>
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	compatible = "samsung,exynos5515";
+	#address-cells = <2>;
+	interrupt-parent = <&gic>;
+	#size-cells = <1>;
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu-map {
+			cluster0 {
+				core0 {
+					cpu = <&cpu0>;
+				};
+
+				core1 {
+					cpu = <&cpu1>;
+				};
+			};
+		};
+
+		cpu0: cpu@0 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a55";
+			reg = <0x0>;
+			enable-method = "psci";
+		};
+
+		cpu1: cpu@100 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a55";
+			reg = <0x100>;
+			enable-method = "psci";
+		};
+	};
+
+	oscclk: osc-clock {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-output-names = "oscclk";
+	};
+
+	pmu {
+		compatible = "arm,cortex-a55-pmu";
+		interrupt-affinity = <&cpu0>,
+				     <&cpu1>;
+		interrupts = <GIC_SPI 99 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 100 IRQ_TYPE_LEVEL_HIGH>;
+	};
+
+	psci {
+		compatible = "arm,psci-1.0";
+		method = "smc";
+	};
+
+	soc: soc@0 {
+		compatible = "simple-bus";
+		ranges = <0x0 0x0 0x0 0x20000000>;
+
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		chipid@10000000 {
+			compatible = "samsung,exynos5515-chipid",
+				     "samsung,exynos850-chipid";
+			reg = <0x10000000 0x100>;
+		};
+
+		sysreg_peri: syscon@10020000 {
+			compatible = "samsung,exynos5515-peri-sysreg", "syscon";
+			reg = <0x10020000 0x10000>;
+			clocks = <&cmu_peri CLK_GOUT_PERI_SYSREG_PCLK>;
+		};
+
+		cmu_peri: clock-controller@10030000 {
+			compatible = "samsung,exynos5515-cmu-peri";
+			reg = <0x10030000 0x10000>;
+			#clock-cells = <1>;
+			clocks = <&oscclk>,
+				 <&cmu_top CLK_DOUT_CMU_PERI_BUS>,
+				 <&cmu_top CLK_DOUT_CMU_PERI_IP>,
+				 <&cmu_top CLK_DOUT_CMU_PERI_UART>;
+			clock-names = "oscclk",
+				      "bus",
+				      "ip",
+				      "uart";
+			samsung,sysreg = <&sysreg_peri>;
+		};
+
+		cmu_fsys: clock-controller@10400000 {
+			compatible = "samsung,exynos5515-cmu-fsys";
+			reg = <0x10400000 0x10000>;
+			#clock-cells = <1>;
+			clocks = <&oscclk>,
+				 <&cmu_top CLK_DOUT_CMU_FSYS_BUS>,
+				 <&cmu_top CLK_DOUT_CMU_FSYS_MMC_CARD>,
+				 <&cmu_top CLK_DOUT_CMU_FSYS_MMC_EMBD>,
+				 <&cmu_top CLK_DOUT_CMU_FSYS_USB20DRD>;
+			clock-names = "oscclk",
+				      "bus",
+				      "mmc_card",
+				      "mmc_embd",
+				      "usb20drd";
+			samsung,sysreg = <&sysreg_fsys>;
+		};
+
+		sysreg_fsys: syscon@10420000 {
+			compatible = "samsung,exynos5515-fsys-sysreg", "syscon";
+			reg = <0x10420000 0x10000>;
+			clocks = <&cmu_fsys CLK_GOUT_FSYS_SYSREG_PCLK>;
+		};
+
+		pmu_system_controller: system-controller@12860000 {
+			compatible = "samsung,exynos5515-pmu",
+				     "samsung,exynos7-pmu",
+				     "syscon";
+			reg = <0x12860000 0x10000>;
+		};
+
+		cmu_top: clock-controller@15410000 {
+			compatible = "samsung,exynos5515-cmu-top";
+			reg = <0x15410000 0x10000>;
+			#clock-cells = <1>;
+			clocks = <&oscclk>;
+			clock-names = "oscclk";
+			samsung,sysreg = <&sysreg_top>;
+		};
+
+		sysreg_top: syscon@15430000 {
+			compatible = "samsung,exynos5515-top-sysreg", "syscon";
+			reg = <0x15430000 0x10000>;
+		};
+
+		gic: interrupt-controller@15601000 {
+			compatible = "arm,gic-400";
+			reg = <0x15601000 0x1000>,
+			      <0x15602000 0x2000>,
+			      <0x15604000 0x2000>,
+			      <0x15606000 0x2000>;
+			#address-cells = <0>;
+			#interrupt-cells = <3>;
+			interrupt-controller;
+			/* VGIC maintenance interrupt is not available */
+		};
+	};
+
+	timer {
+		compatible = "arm,armv8-timer";
+		/*
+		 * Non-updatable, broken stock Samsung bootloader does not
+		 * configure CNTFRQ_EL0
+		 */
+		clock-frequency = <26000000>;
+		interrupts = <GIC_PPI 13
+			     (GIC_CPU_MASK_SIMPLE(8) | IRQ_TYPE_LEVEL_LOW)>,
+			     <GIC_PPI 14
+			     (GIC_CPU_MASK_SIMPLE(8) | IRQ_TYPE_LEVEL_LOW)>,
+			     <GIC_PPI 11
+			     (GIC_CPU_MASK_SIMPLE(8) | IRQ_TYPE_LEVEL_LOW)>,
+			     <GIC_PPI 10
+			     (GIC_CPU_MASK_SIMPLE(8) | IRQ_TYPE_LEVEL_LOW)>,
+			     <GIC_PPI 12
+			     (GIC_CPU_MASK_SIMPLE(8) | IRQ_TYPE_LEVEL_LOW)>;
+	};
+};
+
+#include "arm/samsung/exynos-syscon-restart.dtsi"

-- 
2.55.0


