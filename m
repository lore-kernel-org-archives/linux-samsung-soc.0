Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310743;
	b=hUPljHIYSaOkfglA6mQygYR3yyqPN3FQgiSqUBjo4voOj+eNBondv8MOr8K31DlN/BHy
	 Zzv7c4bGDLL+CtOQaVp/wt6P4lYA/NWcvSnorHKjkrEzXyLpDMkbZvGBAy5iA5CrziD1P
	 HBMSK7vvZJClq4UWMmlgHuJL7KOu4E5IM4+fE3zlhrF9EooC+j2ZrD/vNBnsIqXAwL8c3
	 F/3EMka+LshQCRucd0BUdWZZ73U54yXp43FC2rPER1MzWq2tgVPxa0kElWKY6eAhP8e1Y
	 k/UmxcTO/pBMM5a+Im6mEEoJd/Ic8w8Kcpd1Wto8lJvIqRL1stJCyy1yF6RGpaw+MjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310743;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=UCEvb1yxzFF/42NnD2IXEF7mfTa0xPKK5t42UL/iJRo=;
	b=sAE8UA1j2dZbVoUt226KsA3mKEHboCj5gZFFDnNY4NT+DZwKa45Ejka8E2MYfLSIIWU7
	 XELtnKSsBPY1IDZZAgeZqky49tl4A6nGdKwbsyoow7bFQT4cN72HaNVtoiXZX8YewMmHj
	 KQGLjBaWjYkkJCu8ECXUk2DLDbd+vN/QX7nKoNAiUgZzBKv5TKipoq/hkZeoU+fn1nbo7
	 wdLXLUyYwXOjUddp2AVa+rGrXjrl9YqWgNUU+RWcABX78Fm5zj+PjJDaq8JwzorqUoto5
	 DKi5pJagthsDQbyHymo8TeIajiV32GA7c3VhUmWykdMjYVJqd6tZ0Evld6f51lqg0Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=rR80vAmh;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B063606A330
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 15:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B063606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=rR80vAmh
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261203151221epoutp0377fc4a665ce173dfc7e58937dadc31c7~txxoewnn02238322383epoutp03f
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 15:12:21 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261203151221epoutp0377fc4a665ce173dfc7e58937dadc31c7~txxoewnn02238322383epoutp03f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796310741;
	bh=UCEvb1yxzFF/42NnD2IXEF7mfTa0xPKK5t42UL/iJRo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rR80vAmhi64iP4MA4ag7NmQddvwsXXAU2MfopuQigYPtp2nQeHeb4WxIozaJqu+S6
	 XUa7fVpN2jhQcBPDBunp0GzCZdHee/G1ITce5gUSZUXwMAHKhjPaFp8poOxuuxZRj8
	 ytJAmv8IUQJmnT7pPwuRwe4TgGVwMsQ95bb+Ydeg=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261203151220epcas5p16d03a55c2af41829c61c375925549ac8~txxnTVdy12111321113epcas5p1C;
	Thu,  3 Dec 2026 15:12:20 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.86]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jgJ5H0qJ7z6B9m5; Thu,  3 Dec
	2026 15:12:19 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261203145342epcas5p33d1d376a2aaa484a69fc80cb8b05402a~txhWEx4Fd0225802258epcas5p3S;
	Thu,  3 Dec 2026 14:53:42 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203145339epsmtip187d9320cfa25dde3ec1ccd5043cb6e70~txhTqEuGK0089000890epsmtip1D;
	Thu,  3 Dec 2026 14:53:39 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v4 11/14] arm64: dts: exynos8855: add cmu_top & cmu_peric
 clock DT nodes
Date: Thu,  3 Dec 2026 20:40:43 +0530
Message-Id: <20261203151046.1562399-12-raghav.s@samsung.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203151046.1562399-1-raghav.s@samsung.com>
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
X-CMS-MailID: 20261203145342epcas5p33d1d376a2aaa484a69fc80cb8b05402a
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261203145342epcas5p33d1d376a2aaa484a69fc80cb8b05402a
References: <20261203151046.1562399-1-raghav.s@samsung.com>
	<CGME20261203145342epcas5p33d1d376a2aaa484a69fc80cb8b05402a@epcas5p3.samsung.com>

Add required dt node for cmu_top & cmu_peric block.
This also add sysreg_peric node. sysreg_peric contains
DRCG and MEMCLK SFRs bits which are used in clock driver.

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 arch/arm64/boot/dts/exynos/exynos8855.dtsi | 32 ++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/exynos8855.dtsi b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
index 0333b80eba84..a8c3ae72a2fb 100644
--- a/arch/arm64/boot/dts/exynos/exynos8855.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
@@ -10,6 +10,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/clock/samsung,exynos8855.h>
 
 / {
 	compatible = "samsung,exynos8855";
@@ -170,12 +171,43 @@ pinctrl_cmgp: pinctrl@12030000 {
 			interrupts = <GIC_SPI 114 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		cmu_top: clock-controller@13900000 {
+			compatible = "samsung,exynos8855-cmu-top";
+			reg = <0x13900000 0x10000>;
+			#clock-cells = <1>;
+			clocks = <&oscclk>;
+			clock-names = "oscclk";
+		};
+
 		pinctrl_usi: pinctrl@15030000 {
 			compatible = "samsung,exynos8855-pinctrl";
 			reg = <0x15030000 0x1000>;
 			interrupts = <GIC_SPI 440 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		cmu_peric: clock-controller@15400000 {
+			compatible = "samsung,exynos8855-cmu-peric";
+			reg = <0x15400000 0x10000>;
+			#clock-cells = <1>;
+
+			clocks = <&oscclk>,
+				 <&cmu_top CLKCMU_DOUT_PERIC_NOC>,
+				 <&cmu_top CLKCMU_DOUT_PERIC_MMC_CARD>,
+				 <&cmu_top CLKCMU_DOUT_PERIC_IP>;
+			clock-names = "oscclk",
+				      "bus",
+				      "mmc_card",
+				      "ip";
+			samsung,sysreg = <&sysreg_peric>;
+		};
+
+		sysreg_peric: syscon@15420000 {
+			compatible = "samsung,exynos8855-peric-sysreg",
+				      "syscon";
+			reg = <0x15420000 0x10000>;
+			clocks = <&cmu_peric CLK_GOUT_PERIC_SYSREG_PERIC_PCLK>;
+		};
+
 		pinctrl_peric: pinctrl@15440000 {
 			compatible = "samsung,exynos8855-pinctrl";
 			reg = <0x15440000 0x1000>;
-- 
2.34.1

