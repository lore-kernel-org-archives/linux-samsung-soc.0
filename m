Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884689;
	b=bJlBCQlzXQ3FdqGsD+JXECQOIrka/IgimF4R3g5Fhz8b2fxchY5do3rk82SSMu0cW0F0
	 gEiQ/zlfO2YuO6SMOdO6qOCSQ9FnrEqZmmtqHtp0tYpCs9+5IAVNY3Pwj7HXj8KFGQyBf
	 TtVLuB4XIesp1r4I7PnhmMliXwXgW57oiDOMWkLpcQfbC/4jto5BPO+Bl6WLfFMhL1fF8
	 659d6sHwuPuOejFSZBuaYMfmbfwmCcz4OrSsB10yTdqnzz9WYoiI5kSxQFKmjNyvBpI0K
	 DnJ0qtk3qkY3odi1enwp1swZx4Axo5BkSiGueq4I6IE6sWfjhtVypjOC++4f0iCxE1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884689;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 X-Hop-Count:X-CMS-RootMailID:References;
	bh=1+3+UYB1UHFbj0x+qrVYlll76bJLBMuBtHmTevnSHUY=;
	b=VxEjpU/EnWSnZ4pp7kjE424OoqVlXzWZ7OzeInoXaMKKFOGYtLT/F8xxnXGc+fXSy1WT
	 WYZDaW2VyGwjkWn8BLrbZPdAHdf8+p+YiKfhFYaHk64q3ejuIKFn0NfOUa6HRvtnT/vQj
	 BJZY/OFlEjN5chSHvFIpTs8snzaji210rFFKF1oo/INh+el+c59Axx2ICaMbS2q4BgcFZ
	 5LVF5mWz1iRe1gpo6rfkSDVuT72MFLiRkn4pFnDplYt/mfaPxCaWqdNnr6OHK4K80mgTA
	 YyKquGpNOCssXoXutLWxyBGQ0/kzb16aAbTsy/aSFe8iLXlSdREJja0vyhlh0WLVKIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=VCa9+I50;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A75606A335
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 06:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A75606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=VCa9+I50
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261210063806epoutp011e808c3a971633603805cceafff5a0f4~v0RonvGEN0702707027epoutp01G
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 06:38:06 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261210063806epoutp011e808c3a971633603805cceafff5a0f4~v0RonvGEN0702707027epoutp01G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796884686;
	bh=1+3+UYB1UHFbj0x+qrVYlll76bJLBMuBtHmTevnSHUY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VCa9+I50YxnlqwFADBp0959RLtHaGQ0nEJ6kdqQcdGn8YJ8g1PftRPiw6tI83MseK
	 tWeE46aet8cwUonua5K2zRPw+LKShRj4FOnVgiXr6sE45PEiT42fkUm/RsYzcz5yrD
	 dzSrTO554UJGIQaBVlenPVBEEDkSYM7k/n7ppE2I=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261210063805epcas5p306e55af710e861305b0104f0c8326621~v0Rny4_-a1037410374epcas5p32;
	Thu, 10 Dec 2026 06:38:05 +0000 (GMT)
Received: from epcpadp2new (unknown [182.195.40.142]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jlNLj4tKrz2SSKd; Thu, 10 Dec
	2026 06:38:05 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261210063251epcas5p30a3a7fa78acb62463afecd8554deb327~v0NDTQssD3170331703epcas5p3_;
	Thu, 10 Dec 2026 06:32:51 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063248epsmtip1bb7d8a490981eeffd8b5e6f4867991f8~v0NAF0-IE2259522595epsmtip1F;
	Thu, 10 Dec 2026 06:32:48 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com, Krzysztof Kozlowski
	<krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v5 02/14] dt-bindings: clock: exynos8855: add peris clock
 definitions
Date: Thu, 10 Dec 2026 12:20:11 +0530
Message-Id: <111156771.141796884685669.JavaMail.epsvc@epcpadp2new>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210065023.3056582-1-raghav.s@samsung.com>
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
X-CMS-MailID: 20261210063251epcas5p30a3a7fa78acb62463afecd8554deb327
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261210063251epcas5p30a3a7fa78acb62463afecd8554deb327
References: <20261210065023.3056582-1-raghav.s@samsung.com>
	<CGME20261210063251epcas5p30a3a7fa78acb62463afecd8554deb327@epcas5p3.samsung.com>

Add device tree clock binding definitions for CMU_PERIS

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 .../clock/samsung,exynos8855-clock.yaml       | 21 +++++++++++++++++++
 .../dt-bindings/clock/samsung,exynos8855.h    | 18 ++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
index 9fa1dcbdb85e..23b31ddcf1e2 100644
--- a/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
+++ b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
@@ -29,6 +29,7 @@ properties:
   compatible:
     enum:
       - samsung,exynos8855-cmu-peric
+      - samsung,exynos8855-cmu-peris
       - samsung,exynos8855-cmu-top
 
   clocks:
@@ -73,6 +74,26 @@ allOf:
             - const: mmc_card
             - const: ip
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,exynos8855-cmu-peris
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: External reference clock (76.8 MHz)
+            - description: CMU_PERIS GIC clock (from CMU_TOP)
+            - description: CMU_PERIS NOC clock (from CMU_TOP)
+
+        clock-names:
+          items:
+            - const: oscclk
+            - const: gic
+            - const: bus
+
   - if:
       properties:
         compatible:
diff --git a/include/dt-bindings/clock/samsung,exynos8855.h b/include/dt-bindings/clock/samsung,exynos8855.h
index caafe94baccf..caaa9676a81b 100644
--- a/include/dt-bindings/clock/samsung,exynos8855.h
+++ b/include/dt-bindings/clock/samsung,exynos8855.h
@@ -316,4 +316,22 @@
 #define CLK_GOUT_PERIC_USI04_I2C_IPCLK 73
 #define CLK_GOUT_PERIC_USI05_I2C_IPCLK 74
 
+/* CMU_PERIS */
+#define CLK_MOUT_PERIS_NOC_USER            1
+#define CLK_MOUT_PERIS_GIC                 2
+#define CLK_MOUT_PERIS_GIC_USER            3
+#define CLK_DOUT_PERIS_NOCP                4
+#define CLK_DOUT_PERIS_OTP                 5
+#define CLK_GOUT_PERIS_CMU_PERIS_PCLK      6
+#define CLK_GOUT_PERIS_SYSREG_PERIS_PCLK   7
+#define CLK_GOUT_PERIS_WDT0_PERIS_PCLK     8
+#define CLK_GOUT_PERIS_WDT1_PERIS_PCLK     9
+#define CLK_GOUT_PERIS_GIC_GICCLK         10
+#define CLK_GOUT_PERIS_D_TZPC_PERIS_PCLK  11
+#define CLK_GOUT_PERIS_OTP_CON_SUB_PCLK   12
+#define CLK_GOUT_PERIS_OTP_CON_TOP_PCLK   13
+#define CLK_GOUT_PERIS_PWM_I_PCLK_S0      14
+#define CLK_GOUT_PERIS_SPC_PERIS_PCLK     15
+#define CLK_GOUT_PERIS_TMU_PCLK           16
+
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS8855_H */
-- 
2.34.1


