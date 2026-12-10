Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884689;
	b=r8F+4pe4ZXeRfnoy3pTDd2ueBKEA5Kw82aiGVE/farLe05jE6lDAx9cg3P87wUq8pYyW
	 layVbbyrTKJTK5PufIZUm+s8pUwjhYWPoo7WdPvA3veYJvjWdN1pEAwLiLsWSXvb4C9a5
	 ewlu6FMX6yrrKInAel+xCzcdEwJPSFjzv+reubE8igxcdxYoqRb8Rom3UoIdUKHd6CKFW
	 N9g6WiUwctfTiapvXi8DTDwDSjYvRuYEGkb0RZOBolgGS1di/o+1yOeWiblpuJON6F5v7
	 ZiI6vdu784K9cJu0UiOD1pBpicBuHf13pcoZzl37QXGgCEaSXN7Cy0Fuwzl2hrfAQrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884689;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 X-Hop-Count:X-CMS-RootMailID:References;
	bh=+BnmC8sPH3LJntyt0JoOqX7ZvTiULkcUh8/oQqouDes=;
	b=0KygHSiFbO2I1kKOkDReg7x+eBn7PpcOngevip3mKcqafJN4z65DRwlPf04Ib+9GsDvj
	 OTyw1OtyMcgZuQAWX2A3g+iy7CvdKiqtg7nnd4X8H899El7yHXKG9/dJ9m/vsaZLP271t
	 HpCaYdvh/mzFVk9OPJPDKOSdsFPaggLgyBSC+TbNW6NsJwT1GU/eg3qOYfxO7g00mtTKQ
	 LUpF0vn6kFbIWVWdfVD9BCMuHhbMp9Y3QX3nENPFHkJ8eONJWeMRSLLqPeAihtcCUS5YJ
	 u8AUdRzmVTPX36o63USJccQ9TKFs2rwBweoSF8AA19RQow1iF1RtBtg4yScQb0voCRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=jELXTqKT;
	arc=none smtp.remote-ip=203.254.224.25
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0498A606A329
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 06:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0498A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=jELXTqKT
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261210063806epoutp02254239a2ed457b6d2b7f186242925152~v0RoZsxMz2773827738epoutp02M
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 06:38:06 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261210063806epoutp02254239a2ed457b6d2b7f186242925152~v0RoZsxMz2773827738epoutp02M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796884686;
	bh=+BnmC8sPH3LJntyt0JoOqX7ZvTiULkcUh8/oQqouDes=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jELXTqKTKgms861SoIwPoWFK4C1E/dkpFS9QJbhfx28NcwgPnl+YB5PkBPLsbpal5
	 HlVs+J+D+wTmWz202R/sj5ykSwJ2Jrkh5pnglaWpoUQ8K5wZkIMxJ9WGgbDndhT6+W
	 pS15tECCvs5A4pt6YxIHH2q2wjd7EoMXcRsx0Ffo=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261210063805epcas5p2f02ae15897a3151d5ce5efbda43c3f37~v0RnZHrGW2655326553epcas5p26;
	Thu, 10 Dec 2026 06:38:05 +0000 (GMT)
Received: from epcpadp2new (unknown [182.195.40.142]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jlNLj1pcxz3hhTB; Thu, 10 Dec
	2026 06:38:05 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261210063257epcas5p233e0667ed8eecb493ad5f85e63a895d4~v0NIg29Wt0699806998epcas5p2j;
	Thu, 10 Dec 2026 06:32:57 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063254epsmtip13dd9d6b2ff43925281392d5c5a850cc6~v0NF8GtWO2265422654epsmtip1E;
	Thu, 10 Dec 2026 06:32:54 +0000 (GMT)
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
Subject: [PATCH v5 04/14] dt-bindings: clock: exynos8855: add usb clock
 definitions
Date: Thu, 10 Dec 2026 12:20:13 +0530
Message-Id: <295221641.101796884685248.JavaMail.epsvc@epcpadp2new>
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
X-CMS-MailID: 20261210063257epcas5p233e0667ed8eecb493ad5f85e63a895d4
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261210063257epcas5p233e0667ed8eecb493ad5f85e63a895d4
References: <20261210065023.3056582-1-raghav.s@samsung.com>
	<CGME20261210063257epcas5p233e0667ed8eecb493ad5f85e63a895d4@epcas5p2.samsung.com>

Add device tree clock binding definitions for CMU_USB

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 .../clock/samsung,exynos8855-clock.yaml       | 21 ++++++++++++++++++
 .../dt-bindings/clock/samsung,exynos8855.h    | 22 +++++++++++++++++++
 2 files changed, 43 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
index 3e7f1b8224d6..b5bc1dcc77f2 100644
--- a/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
+++ b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
@@ -32,6 +32,7 @@ properties:
       - samsung,exynos8855-cmu-peric
       - samsung,exynos8855-cmu-peris
       - samsung,exynos8855-cmu-top
+      - samsung,exynos8855-cmu-usb
 
   clocks:
     minItems: 1
@@ -143,6 +144,26 @@ allOf:
       required:
         - samsung,sysreg
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,exynos8855-cmu-usb
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: External reference clock (76.8 MHz)
+            - description: CMU_USB NOC clock (from CMU_TOP)
+            - description: CMU_USB USB20DRD clock (from CMU_TOP)
+
+        clock-names:
+          items:
+            - const: oscclk
+            - const: bus
+            - const: usb20drd
+
 required:
   - compatible
   - reg
diff --git a/include/dt-bindings/clock/samsung,exynos8855.h b/include/dt-bindings/clock/samsung,exynos8855.h
index 719b3e9a7965..baa6ecfdd11e 100644
--- a/include/dt-bindings/clock/samsung,exynos8855.h
+++ b/include/dt-bindings/clock/samsung,exynos8855.h
@@ -352,4 +352,26 @@
 #define CLK_GOUT_HSI_UFS_EMBD_I_FMP_CLK     15
 #define CLK_GOUT_HSI_UFS_EMBD_UNIPRO_HSI    16
 
+/* CMU_USB */
+#define CLK_MOUT_USB_NOC_USER              1
+#define CLK_MOUT_USB_USB20DRD              2
+#define CLK_MOUT_USB_USB20DRD_USER         3
+#define CLK_DOUT_USB_NOC_DIV3              4
+#define CLK_GOUT_USB_CMU_USB_PCLK          5
+#define CLK_GOUT_USB_SYSREG_USB_PCLK       6
+#define CLK_GOUT_USB_D_TZPC_USB_PCLK   7
+#define CLK_GOUT_USB_PPMU_D_USB_ACLK   8
+#define CLK_GOUT_USB_PPMU_D_USB_PCLK   9
+#define CLK_GOUT_USB_S2MPU_S0_PMMU0_USB_CLK 10
+#define CLK_GOUT_USB_S2MPU_S0_USB_CLK  11
+#define CLK_GOUT_USB_S2PC_USB_PCLK     12
+#define CLK_GOUT_USB_SPC_USB_PCLK      13
+#define CLK_GOUT_USB_URAM_ACLK         14
+#define CLK_GOUT_USB_USB20DRD_TOP_I_EUSB_CTRL_PCLK 15
+#define CLK_GOUT_USB_USB20DRD_TOP_I_USBLINK_ACLK 16
+#define CLK_GOUT_USB_USB20DRD_TOP_I_USBSUBCTL_APB_PCLK 17
+#define CLK_GOUT_USB_AS_APB_EUSBPHY_USB_PCLKM 18
+#define CLK_GOUT_USB_USB20DRD_TOP_I_EUSB_APB_CLK 19
+#define CLK_GOUT_USB_USB20DRD_TOP_I_USB20DRD_REF_CLK_40 20
+
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS8855_H */
-- 
2.34.1


