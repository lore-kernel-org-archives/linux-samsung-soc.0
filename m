Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797883743;
	b=5bLMRBwY5nVz/xt/xmLZFL3V9xD1RkmIf2l9xg3FvsjcfZDTH7oeMM5nanF/o20alTLy
	 DPcfk35IRuqjjtEaaag70h5E1M715jfiVQ1AoiALx297woFuaGoEkAZ50aampBlE4meX7
	 5tdapyl5vHJShYAZwqKHHik8ZFH1//C5th30FLN6XphmTwMgLjnEou7ZxW9wJKTD2hG9m
	 HWbuGHNvIDHDWC2IF3Hvgt3SgUvIylYp8Hw+HtXPOE+Cnxg+5vvZv4vRq9f9WiFMwqh8Q
	 N38farUzco1ezfCDKlBRoe//6BL/UGEpa+fGAqCINLkHFpv8SDbtzAaWfRtgFKpjyLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883743;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iMtzLrrFF8SuFBDF8UGFewxQ/rEt1ynDAEQO/hGGOCk=;
	b=AYG5bHUQd42l4CMadgwQsDR+Wq2kCJ+1kF3YTNL8/bovZKhMM3DkzUqAgdJfYlm3FfJi
	 4I+ErSWs3DUlo6uqlliPeYlK71mOJ/ixOtbMYtD+4DMZoOEQOxiyKGvu5iuapAj0Hclhu
	 eUhuSgCG1Z3Ah+kckkgg2u5OGH03D5OjH9yjDnxjjQWoeSJw8OstrVRT+ifOpmj5PXzNL
	 NfyPQFkrkNEnCORh7wShhnNujtUNZBGGYccpj8kVajgqAZxTNdtQrlHQ02mTmdNGlphkI
	 2oG5noVY3vGAAMmtydpi2zeTIXJ8W0PJgg3/YWE6ZztKp7j0/jBs2DPI3v18kP0lNpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMhHRYvD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD1F606A6A4;
	Mon, 21 Dec 2026 20:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMhHRYvD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797883743;
	b=QjNAdTca9Bj3yKSp6NjFfoEefOObMurXJJ1HZVYMmmjThfTtVflafhpMx1mqW6umA5Cg
	 phawB3+fsc/ca7bPC+YJ94hZLleCATK2+z4+8vJF+hsLbu5PSwzMNl9PgBh/c9DL6VONw
	 axTKpvCwyarwS5uAdcOu1j+moyVCLIfZBNnE1pUsE5mx0GpkYlFk8N3GOuVkDmbJqOKvJ
	 gF6tkeJlcF/dPwn/7QWUPtuBdkuI17kIN1Pm96UYhtFdZAPkEoTyLcuh+wSkEDc7dG6nZ
	 argLQjNi+iis9cnStPgBVnVSJ6ekmK9rH2bDFMQzPeO8hzKgQJCRqgwU8Ddn5OrgnPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797883743;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iMtzLrrFF8SuFBDF8UGFewxQ/rEt1ynDAEQO/hGGOCk=;
	b=v0v/UUime5ApmihQLS3VUpWl5hs67PCsYiov5J2VRIKVzBxrzh2mSEduWJRn3nA01uK4
	 xjtCaBfpXZ/5GiOzbtdtY83fUCfVw2h9ZNLkoQ/Ihw+BdFuPgWFMynr4u0emD+nA0rkko
	 2RQ8XOlHCmxehr/3QXTwjq9kJZKPTOrw+dFAxmCYQIIeQo6JluwBi96EW0zb9tR6SWHP+
	 nJpBp7ikykf/HmJMCWngAG4sn/9jzhQ6Z9vRJolaTlhz/90E1uJ23kJJT3x3S5KH33ng+
	 cfmwJZNj4WE98X3fp/bDOLPUynsh4agJRVcZOxtJbxxVWalO0WSXmtB+MmI4E2Qj2PA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3BAA21F000DA;
	Mon, 21 Dec 2026 20:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883742;
	bh=iMtzLrrFF8SuFBDF8UGFewxQ/rEt1ynDAEQO/hGGOCk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZMhHRYvDyX3ClAIyRFiO8+irKoEvQ/L1sqFyEgVRRZPnE5qu+4OVzRg7b1mwi1rEz
	 WOv99w1SQDyijRvc600NWL8lO9XTsHJ5IFT8/cC/OHtFSeqAq8CjPAGXPhCUh6wTgb
	 mOot+B+bdEmBf1TC5d6JQxi9yqwrv0BzQFDoC9K0ktC3dOidSZvEoR1fQp+gsSIaf7
	 oNiBJJF8cQ2T6PjiJdyTxx53NpeEyIu0ka1aoX9ANl60+dWhQ4iCt29BOX86W/f7Ge
	 Dv1WzMPT4kH+2qLCEktAq5L+lZcPlOgfFpBaH2GUStFPaY46a+V2fjlZqiHJzIPzmg
	 yfruC2C6kU/0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 955885644B;
	Mon, 21 Dec 2026 20:09:01 +0000 (UTC)
From: Aiden Isik via B4 Relay <devnull+aidenisik.member.fsf.org@kernel.org>
Date: Mon, 21 Dec 2026 20:08:59 +0000
Subject: [PATCH v4 5/5] arm64: dts: exynos: Add initial support for Samsung
 Galaxy Watch FE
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
Message-Id: <20261221-for-next-lucky7-v4-5-53db140646c2@member.fsf.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5339;
 i=aidenisik@member.fsf.org; h=from:subject:message-id;
 bh=P9WNlO0F3JEY2qRk5rECVUxt/g5yeZvxXY4nsVK6Lzg=;
 b=owEBiQJ2/ZANAwAIAUknAbLEetfrAcsmYgBrKYdb8A4nwfg4/EegJmf/atNnyrSBkUqucacAR
 qC8/vBEXXmJAk8EAAEIADkWIQSDy8UkXGpc3JNbEaVJJwGyxHrX6wUCaymHWxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQSScBssR61+uK0g/8DZf9IsRUsQ5cFxMIP3L+BCTWVY6ZfME
 5LCMDSLu5EEZ8LpqDXqCuwhOs+miDL0ZCroqdwA2ga3oOYkjnDwpTsQ+fYlIj3U2BbfCzBPiZQo
 B3tZirJDN3O03i53OwPphHx7igtLXR6180hV2VtC8saBGGK3YOGdIl6LkCc10MAoCtM96ELF8NM
 RuwH0aoZ8uwG4+R8kGOO0L6v+coxn/rwLKiONlbBRyLEhvLmUzFDv9jxW2W+1HUSCU+xGXg0XPg
 29y/5UB11uQdvSzexnyDx3JsdMKEWklifko8Kne5X2cmLGnIBvjrJaUZw5Uae8OgV/xHw1WXamV
 c2TyIcWZv8zuBmgP2D8IGE4u6sxvW2OX8FTTlnPOXNVjY89ky2Yx9QcX4vXCBNeLkUIGUguZ3dn
 pZgg5c/124MdJju0oufN++aQTIMkp/smQjqjaB1/ncgZbVUWoDj8zkGYhnzw21sCB7o9ixxV7YL
 OVVKf8MVSAUYZ0CFKF60UxxL8ot4lAlbyexpxL7ijeTm9n2a1Jy4qEFrtSmYbd9gEAkUX5zGqnS
 Y740DnjZw0oZiAv7vAKX6cB4QBNzgjStULwu25Kgn6aFuhJ3147f8gmrvY7MY64+cKG86I929pf
 XcuoPJcqi5c21pxsLTv9hc4gQgzaIm8xTR6zcZwLMRRaH9bg15aw=
X-Developer-Key: i=aidenisik@member.fsf.org; a=openpgp;
 fpr=83CBC5245C6A5CDC935B11A5492701B2C47AD7EB
X-Endpoint-Received: by B4 Relay for aidenisik@member.fsf.org/default with
 auth_id=956
X-Original-From: Aiden Isik <aidenisik@member.fsf.org>
Reply-To: aidenisik@member.fsf.org
Content-Transfer-Encoding: 7bit

From: Aiden Isik <aidenisik@member.fsf.org>

The Samsung Galaxy Watch FE (SM-R861/SM-R866), codenamed lucky7, is a
smartwatch developed by Samsung and released in 2024. It has 1.5GiB RAM,
16GiB of eMMC storage, an Exynos5515 (W920) SoC, and a 396x396 display.

Support for the following is added by this device tree:
- Bootloader framebuffer
- Memory

Signed-off-by: Aiden Isik <aidenisik@member.fsf.org>
---
 arch/arm64/boot/dts/exynos/Makefile              |   1 +
 arch/arm64/boot/dts/exynos/exynos5515-lucky7.dts | 215 +++++++++++++++++++++++
 2 files changed, 216 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/Makefile b/arch/arm64/boot/dts/exynos/Makefile
index 7534b773d28f..3ff3c643fc5c 100644
--- a/arch/arm64/boot/dts/exynos/Makefile
+++ b/arch/arm64/boot/dts/exynos/Makefile
@@ -6,6 +6,7 @@ dtb-$(CONFIG_ARCH_EXYNOS) += \
 	exynos2200-g0s.dtb		\
 	exynos5433-tm2.dtb		\
 	exynos5433-tm2e.dtb		\
+	exynos5515-lucky7.dtb		\
 	exynos7-espresso.dtb		\
 	exynos7870-a2corelte.dtb	\
 	exynos7870-j5y17lte.dtb		\
diff --git a/arch/arm64/boot/dts/exynos/exynos5515-lucky7.dts b/arch/arm64/boot/dts/exynos/exynos5515-lucky7.dts
new file mode 100644
index 000000000000..0193a5d99f5c
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/exynos5515-lucky7.dts
@@ -0,0 +1,215 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Samsung Galaxy Watch FE (lucky7/SM-R861/SM-R866) device tree source
+ *
+ * Copyright (c) 2026 Aiden Isik <aidenisik+git@member.fsf.org>
+ */
+
+/dts-v1/;
+#include "exynos5515.dtsi"
+
+/ {
+	compatible = "samsung,lucky7", "samsung,exynos5515";
+	chassis-type = "watch";
+	model = "Samsung Galaxy Watch FE (SM-R861/SM-R866)";
+
+	chosen {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <1>;
+
+		framebuffer@9e0cf000 {
+			compatible = "simple-framebuffer";
+			reg = <0x0 0x9e0cf000 (396 * 396 * 4)>;
+			format = "a8r8g8b8";
+			height = <396>;
+			stride = <(396 * 4)>;
+			width = <396>;
+		};
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x0 0x80000000 0x3ea00000>,
+		      <0x0 0xc0000000 0x20000000>;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <1>;
+
+		/*
+		 * Some of these misc-rmem regions belong to memory-mapped
+		 * devices, and will be assigned to drivers as support
+		 * is added.
+		 *
+		 * Other regions belong to the TrustZone firmware and should
+		 * never be touched.
+		 */
+		misc-rmem@87000000 {
+			reg = <0x0 0x87000000 0x200000>;
+			no-map;
+		};
+
+		misc-rmem@87fff000 {
+			reg = <0x0 0x87fff000 0x1000>;
+			no-map;
+		};
+
+		misc-rmem@8a000000 {
+			reg = <0x0 0x8a000000 0x31000>;
+			no-map;
+		};
+
+		misc-rmem@8d800000 {
+			reg = <0x0 0x8d800000 0x180000>;
+			no-map;
+		};
+
+		misc-rmem@8ffff000 {
+			reg = <0x0 0x8ffff000 0x33000>;
+			no-map;
+		};
+
+		misc-rmem@90100000 {
+			reg = <0x0 0x90100000 0x200000>;
+			no-map;
+		};
+
+		misc-rmem@98a00000 {
+			reg = <0x0 0x98a00000 0x600000>;
+			no-map;
+		};
+
+		misc-rmem@9a000000 {
+			reg = <0x0 0x9a000000 0xc00000>;
+			no-map;
+		};
+
+		misc-rmem@9b000000 {
+			reg = <0x0 0x9b000000 0x400000>;
+			no-map;
+		};
+
+		misc-rmem@9bd00000 {
+			reg = <0x0 0x9bd00000 0x208000>;
+			no-map;
+		};
+
+		misc-rmem@9c000000 {
+			reg = <0x0 0x9c000000 0x20000>;
+			no-map;
+		};
+
+		framebuffer@9e0cf000 {
+			/*
+			 * Reserve up to the end of the final page of the
+			 * framebuffer region, to prevent memory aliasing.
+			 *
+			 * size: align((396 * 396 * 4), 0x1000)
+			 */
+			reg = <0x0 0x9e0cf000 0x9a000>;
+			no-map;
+		};
+
+		misc-rmem@a0000000 {
+			reg = <0x0 0xa0000000 0x10000>;
+			no-map;
+		};
+
+		misc-rmem@a0010000 {
+			reg = <0x0 0xa0010000 0x400000>;
+			no-map;
+		};
+
+		misc-rmem@a0510000 {
+			reg = <0x0 0xa0510000 0x1000>;
+			no-map;
+		};
+
+		misc-rmem@a0900000 {
+			reg = <0x0 0xa0900000 0x2000>;
+			no-map;
+		};
+
+		misc-rmem@a0902000 {
+			reg = <0x0 0xa0902000 0x1000>;
+			no-map;
+		};
+
+		misc-rmem@a0910000 {
+			reg = <0x0 0xa0910000 0x3c000>;
+			no-map;
+		};
+
+		misc-rmem@b0000000 {
+			reg = <0x0 0xb0000000 0x200000>;
+			no-map;
+		};
+
+		misc-rmem@b1000000 {
+			reg = <0x0 0xb1000000 0x200000>;
+			no-map;
+		};
+
+		misc-rmem@bbfff000 {
+			reg = <0x0 0xbbfff000 0x1000000>;
+			no-map;
+		};
+
+		misc-rmem@bcfff000 {
+			reg = <0x0 0xbcfff000 0x1000>;
+			no-map;
+		};
+
+		misc-rmem@bd430000 {
+			reg = <0x0 0xbd430000 0x1250000>;
+			no-map;
+		};
+
+		misc-rmem@d0000000 {
+			reg = <0x0 0xd0000000 0x5d00000>;
+			no-map;
+		};
+
+		misc-rmem@dc444000 {
+			reg = <0x0 0xdc444000 0x2bbc000>;
+			no-map;
+		};
+
+		misc-rmem@df005000 {
+			reg = <0x0 0xdf005000 0x1000>;
+			no-map;
+		};
+
+		misc-rmem@df008000 {
+			reg = <0x0 0xdf008000 0x1000>;
+			no-map;
+		};
+
+		misc-rmem@df009000 {
+			reg = <0x0 0xdf009000 0x12000>;
+			no-map;
+		};
+
+		misc-rmem@df01b000 {
+			reg = <0x0 0xdf01b000 0x21000>;
+			no-map;
+		};
+
+		misc-rmem@df03c000 {
+			reg = <0x0 0xdf03c000 0x1000>;
+			no-map;
+		};
+
+		misc-rmem@df03d000 {
+			reg = <0x0 0xdf03d000 0xfc3000>;
+			no-map;
+		};
+	};
+};
+
+&oscclk {
+	clock-frequency = <26000000>;
+};

-- 
2.55.0


