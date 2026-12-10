Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884506;
	b=YmeZa6dWu6YvQwsvI9i7ezUqZ+aeb1Mm6oT4ZRQeYwNNWkbn6pIdl9Iwiu24dDv3WgXV
	 tF/lrvt1a9nAAoq/qp+Fj5RA5dIruCO6tuQG4+pI6b6rnF5KEJzcysOqDYM0myfWbiyNr
	 H48drmGa8L34cL6UyTEcTnOLuLj00Ro8aQnmw/RMj6e/RuEDPlxQXX1QC7ssbdKhhY3u3
	 nGRPzwHBIetErJSYj5tv7yFJ5TK8McHBDTPfNmjFHFDXLybTyQqDhD/0qCxXaSENO5c02
	 QPYUzobqBwf/t1dNPKe6SprSRG6EBayPJ1P9/Wpy9xN7mnlFKVnx6yifLWwT0f9l9bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884506;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 X-Hop-Count:X-CMS-RootMailID:References;
	bh=jEUZyojGMZ/kt059nTEhclvTR94pmCUStj8ZPeTIkU4=;
	b=vG8vFvORdUDRAdue2hYzI9UaVb+r3dxnk2nQK5aOsSJrqbbclF7aahvfRYA2o5LOZ4RG
	 9VA8e6RDohNs+vCCVRJqyCYis8Obc/3MT5OdfCsfGrk0xQJXJNXDNehUwBjy/GT9/t4J+
	 ebI0bHz2ZhnR2iDMRJ6I1MLEJ11S3X/4qj3RN4A3HtCkPHEmxM5ioPSKq4qYiMBE1Mt6Z
	 LQzwR1PqZE94npYbEQQawDATaNLeyvX5/jo0nAkJrx+ep0xvrf6l0Zm9nQjeB92V7VBVI
	 teThgcF/tNQwGz//6evJ9WBL1auAdcpwhxAsXVuu+cTZt8jsaWZ8E7+7YSEQMSpeDKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=hr2dw4y3;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA016606A325
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 06:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA016606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=hr2dw4y3
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261210063504epoutp040af07ec43affb50ddc364e8478a28022~v0O_0rGhU2977529775epoutp04P
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 06:35:04 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261210063504epoutp040af07ec43affb50ddc364e8478a28022~v0O_0rGhU2977529775epoutp04P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796884504;
	bh=jEUZyojGMZ/kt059nTEhclvTR94pmCUStj8ZPeTIkU4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hr2dw4y35ZPjL1DhAP1wzopJlY2MmrjWySxw1/t8myf6Juy947HhJJ5nzT8Eykwri
	 jM0Mmck6ZtJuHrjFpvtq6g00PWWWrciL4sMZsl4+aCs4/TkDRoIe0kG0HdLjNAHBhG
	 egixV82HA2/1SxxiamikrgN6yANBZizAdRvmCpoA=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261210063503epcas5p149d40da8fe8d7a85e4a043daa4b85539~v0O_X_4Tn2802628026epcas5p1f;
	Thu, 10 Dec 2026 06:35:03 +0000 (GMT)
Received: from epcpadp1new (unknown [182.195.40.141]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jlNHC5dd0z6B9m5; Thu, 10 Dec
	2026 06:35:03 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261210063247epcas5p43fa6380d728a6942b9019eaab3767ec7~v0M-2pZH22763727637epcas5p4a;
	Thu, 10 Dec 2026 06:32:47 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063245epsmtip14163d3f5ef66e1b881378a9e397bafc2~v0M9Jg0Y22259122591epsmtip1B;
	Thu, 10 Dec 2026 06:32:44 +0000 (GMT)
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
Subject: [PATCH v5 01/14] dt-bindings: clock: exynos8855: add top & peric
 clock definitions
Date: Thu, 10 Dec 2026 12:20:10 +0530
Message-Id: <1582071873.61796884503780.JavaMail.epsvc@epcpadp1new>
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
X-CMS-MailID: 20261210063247epcas5p43fa6380d728a6942b9019eaab3767ec7
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261210063247epcas5p43fa6380d728a6942b9019eaab3767ec7
References: <20261210065023.3056582-1-raghav.s@samsung.com>
	<CGME20261210063247epcas5p43fa6380d728a6942b9019eaab3767ec7@epcas5p4.samsung.com>

Add device tree clock binding definitions for CMU_TOP & CMU_PERIC

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 .../clock/samsung,exynos8855-clock.yaml       | 133 ++++++++
 .../dt-bindings/clock/samsung,exynos8855.h    | 319 ++++++++++++++++++
 2 files changed, 452 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
 create mode 100644 include/dt-bindings/clock/samsung,exynos8855.h

diff --git a/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
new file mode 100644
index 000000000000..9fa1dcbdb85e
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
@@ -0,0 +1,133 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/samsung,exynos8855-clock.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung Exynos 8855 SoC clock controller
+
+maintainers:
+  - Raghav Sharma <raghav.s@samsung.com>
+
+description: |
+  Exynos 8855 clock controller is comprised of several CMU units, generating
+  clocks for different domains. Those CMU units are modeled as separate device
+  tree nodes, and might depend on each other. Root clocks in that clock tree are
+  two external clocks as OSCCLK/XTCXO (76.8 MHz) and RTCCLK/XrtcXTI (32768 Hz).
+  The external OSCCLK must be defined as fixed-rate clock in dts.
+
+  CMU_TOP is a top-level CMU, where all base clocks are prepared using PLLs and
+  dividers; all other clocks of function blocks (other CMUs) are usually
+  derived from CMU_TOP.
+
+  Each clock is assigned an identifier and client nodes can use this identifier
+  to specify the clock which they consume. All clocks available for usage
+  in clock consumer nodes are defined as preprocessor macros in
+  'include/dt-bindings/clock/samsung,exynos8855.h' header.
+
+properties:
+  compatible:
+    enum:
+      - samsung,exynos8855-cmu-peric
+      - samsung,exynos8855-cmu-top
+
+  clocks:
+    minItems: 1
+    maxItems: 4
+
+  clock-names:
+    minItems: 1
+    maxItems: 4
+
+  "#clock-cells":
+    const: 1
+
+  reg:
+    maxItems: 1
+
+  samsung,sysreg:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to system registers interface.
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,exynos8855-cmu-peric
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: External reference clock (76.8 MHz)
+            - description: CMU_PERIC NOC clock (from CMU_TOP)
+            - description: CMU_PERIC MMC_CARD clock (from CMU_TOP)
+            - description: CMU_PERIC IP clock (from CMU_TOP)
+
+        clock-names:
+          items:
+            - const: oscclk
+            - const: bus
+            - const: mmc_card
+            - const: ip
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,exynos8855-cmu-top
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: External reference clock (76.8 MHz)
+
+        clock-names:
+          items:
+            - const: oscclk
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,exynos8855-cmu-top
+    then:
+      properties:
+        samsung,sysreg: false
+    else:
+      required:
+        - samsung,sysreg
+
+required:
+  - compatible
+  - reg
+  - "#clock-cells"
+  - clocks
+  - clock-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/samsung,exynos8855.h>
+
+    cmu_peric0: clock-controller@15400000 {
+        compatible = "samsung,exynos8855-cmu-peric";
+        reg = <0x15400000 0x8000>;
+        #clock-cells = <1>;
+
+        clocks = <&xtcxo>,
+                 <&cmu_top CLKCMU_DOUT_PERIC_NOC>,
+                 <&cmu_top CLKCMU_DOUT_PERIC_MMC_CARD>,
+                 <&cmu_top CLKCMU_DOUT_PERIC_IP>;
+        clock-names = "oscclk",
+                      "bus",
+                      "mmc_card",
+                      "ip";
+        samsung,sysreg = <&sysreg_peric>;
+    };
+
+...
diff --git a/include/dt-bindings/clock/samsung,exynos8855.h b/include/dt-bindings/clock/samsung,exynos8855.h
new file mode 100644
index 000000000000..caafe94baccf
--- /dev/null
+++ b/include/dt-bindings/clock/samsung,exynos8855.h
@@ -0,0 +1,319 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2026 Samsung Electronics Co., Ltd.
+ * Author: Raghav Sharma <raghav.s@samsung.com>
+ *
+ * Device Tree binding constants for Exynos 8855 clock controller.
+ */
+
+#ifndef _DT_BINDINGS_CLOCK_EXYNOS8855_H
+#define _DT_BINDINGS_CLOCK_EXYNOS8855_H
+
+/* CMU_TOP  */
+#define FOUT_SHARED0_PLL		   1
+#define FOUT_SHARED1_PLL		   2
+#define FOUT_SHARED2_PLL		   3
+#define FOUT_SHARED3_PLL		   4
+#define FOUT_SHARED4_PLL		   5
+#define FOUT_MMC_PLL			   6
+#define MOUT_SHARED0_PLL		   7
+#define MOUT_SHARED1_PLL		   8
+#define MOUT_SHARED2_PLL		   9
+#define MOUT_SHARED3_PLL		   10
+#define MOUT_SHARED4_PLL		   11
+#define MOUT_MMC_PLL			   12
+#define CLKCMU_MOUT_PERIC_NOC              13
+#define CLKCMU_MOUT_PERIC_MMC_CARD         14
+#define CLKCMU_MOUT_PERIC_IP               15
+#define CLKCMU_DOUT_PERIC_NOC              16
+#define CLKCMU_DOUT_PERIC_MMC_CARD         17
+#define CLKCMU_DOUT_PERIC_IP               18
+#define DOUT_SHARED0_DIV1		   19
+#define DOUT_SHARED0_DIV2		   20
+#define DOUT_SHARED0_DIV3		   21
+#define DOUT_SHARED0_DIV4		   22
+#define DOUT_SHARED1_DIV1		   23
+#define DOUT_SHARED1_DIV2		   24
+#define DOUT_SHARED1_DIV3		   25
+#define DOUT_SHARED1_DIV4		   26
+#define DOUT_SHARED2_DIV1		   27
+#define DOUT_SHARED2_DIV2		   28
+#define DOUT_SHARED2_DIV3		   29
+#define DOUT_SHARED2_DIV4		   30
+#define DOUT_SHARED3_DIV1		   31
+#define DOUT_SHARED3_DIV2		   32
+#define DOUT_SHARED3_DIV3		   33
+#define DOUT_SHARED3_DIV4		   34
+#define DOUT_SHARED4_DIV1		   35
+#define DOUT_SHARED4_DIV2		   36
+#define DOUT_SHARED4_DIV3		   37
+#define DOUT_SHARED4_DIV4		   38
+#define FOUT_MMC_PLL_DIV1                  39
+#define FOUT_MMC_PLL_DIV2                  40
+#define CLKCMU_MOUT_PERIS_GIC              41
+#define CLKCMU_MOUT_PERIS_NOC              42
+#define CLKCMU_DOUT_PERIS_GIC              43
+#define CLKCMU_DOUT_PERIS_NOC              44
+#define FOUT_MMC_PLL_CLKOUT_DIV2           45
+#define CLKCMU_MOUT_HSI_NOC                46
+#define CLKCMU_MOUT_HSI_UFS_EMBD           47
+#define CLKCMU_DOUT_HSI_NOC                48
+#define CLKCMU_DOUT_HSI_UFS_EMBD           49
+#define CLKCMU_MOUT_USB_NOC                50
+#define CLKCMU_MOUT_USB_USB20DRD           51
+#define CLKCMU_DOUT_USB_NOC                52
+#define CLKCMU_DOUT_USB_USB20DRD           53
+#define FOUT_MIF_SWITCH_PLL		   54
+#define MOUT_MIF_SWITCH_PLL		   55
+#define FOUT_MMC_PLL_DIV3                  56
+#define FOUT_MMC_PLL_DIV4                  57
+#define FOUT_MIF_SWITCH_PLL_DIV1           58
+#define FOUT_MIF_SWITCH_PLL_DIV2           59
+#define FOUT_MIF_SWITCH_PLL_DIV3           60
+#define FOUT_MIF_SWITCH_PLL_DIV4           61
+#define CLKCMU_MOUT_AUD_CPU                62
+#define CLKCMU_MOUT_AUD_NOC                63
+#define CLKCMU_MOUT_CPUCL0_SWITCH          64
+#define CLKCMU_MOUT_CPUCL0_NOCP            65
+#define CLKCMU_MOUT_DSU_SWITCH             66
+#define CLKCMU_MOUT_CPUCL1_SWITCH          67
+#define CLKCMU_MOUT_CIS_CLK0               68
+#define CLKCMU_MOUT_CIS_CLK1               69
+#define CLKCMU_MOUT_CIS_CLK2               70
+#define CLKCMU_MOUT_CIS_CLK3               71
+#define CLKCMU_MOUT_CIS_CLK4               72
+#define CLKCMU_MOUT_CMU_BOOST_TOP          73
+#define CLKCMU_MOUT_CMU_BOOST              74
+#define CLKCMU_MOUT_CMU_BOOST_CPU          75
+#define CLKCMU_MOUT_CMU_BOOST_MIF0         76
+#define CLKCMU_MOUT_CSIS_NOC               77
+#define CLKCMU_MOUT_CSTAT_NOC              78
+#define CLKCMU_MOUT_CSTAT_BYRP             79
+#define CLKCMU_MOUT_DPU_NOC                80
+#define CLKCMU_MOUT_G3DCORE_SWITCH         81
+#define CLKCMU_MOUT_M2M_NOC                82
+#define CLKCMU_MOUT_M2M_JPEG               83
+#define CLKCMU_MOUT_M2M_GDC                84
+#define CLKCMU_MOUT_MIF1_NOCP              85
+#define CLKCMU_MOUT_MFC_NOC                86
+#define CLKCMU_MOUT_MIF0_NOCP              87
+#define CLKCMU_MOUT_NOCL0_NOC              88
+#define CLKCMU_MOUT_NOCL1A_NOC             89
+#define CLKCMU_MOUT_RGBP_NOC               90
+#define CLKCMU_MOUT_YUVP_NOC               91
+#define CLKCMU_MOUT_ALIVE_NOC              92
+#define CLKCMU_MOUT_CSIS_DCPHY             93
+#define CLKCMU_MOUT_CSIS_OIS               94
+#define CLKCMU_MOUT_ICPU_NOCD_0            95
+#define CLKCMU_MOUT_ICPU_NOCD_1            96
+#define CLKCMU_MOUT_GNPU0_NOC              97
+#define CLKCMU_MOUT_GNPU0_XMAA             98
+#define CLKCMU_MOUT_SDMA_NOC               99
+#define CLKCMU_MOUT_DNC_HTU               100
+#define CLKCMU_MOUT_DNC_NOC               101
+#define CLKCMU_MOUT_PSP_NOC               102
+#define CLKCMU_MOUT_G3D_NOCP              103
+#define CLKCMU_MOUT_USI_NOC               104
+#define CLKCMU_MOUT_USI_IP                105
+#define CLKCMU_MOUT_CPUCL0_DBG_NOC        106
+#define CLKCMU_MOUT_BOOST_RCO             107
+#define CLKCMU_MOUT_MIF0_SWITCH           108
+#define CLKCMU_MOUT_MIF1_SWITCH           109
+#define CLKCMU_MOUT_NOCL1B_NOC            110
+#define CLKCMU_MOUT_CPUCL2_SWITCH         111
+#define CLKCMU_MOUT_CMU_BOOST_MIF1        112
+#define CLKCMU_MOUT_CSTAT_MCSC            113
+#define CLKCMU_MOUT_G3D_HTU               114
+#define CLKCMU_DOUT_AUD_CPU               115
+#define CLKCMU_DOUT_AUD_NOC               116
+#define CLKCMU_DOUT_CPUCL0_SWITCH         117
+#define CLKCMU_DOUT_CPUCL0_NOCP           118
+#define CLKCMU_DOUT_DSU_SWITCH            119
+#define CLKCMU_DOUT_CPUCL1_SWITCH         120
+#define CLKCMU_DOUT_CIS_CLK0              121
+#define CLKCMU_DOUT_CIS_CLK1              122
+#define CLKCMU_DOUT_CIS_CLK2              123
+#define CLKCMU_DOUT_CIS_CLK3              124
+#define CLKCMU_DOUT_CIS_CLK4              125
+#define CLKCMU_DOUT_CMU_BOOST_TOP         126
+#define CLKCMU_DOUT_CMU_BOOST             127
+#define CLKCMU_DOUT_CMU_BOOST_CPU         128
+#define CLKCMU_DOUT_CMU_BOOST_MIF0        129
+#define CLKCMU_DOUT_CSIS_NOC              130
+#define CLKCMU_DOUT_CSTAT_NOC             131
+#define CLKCMU_DOUT_CSTAT_BYRP            132
+#define CLKCMU_DOUT_DPU_NOC               133
+#define CLKCMU_DOUT_G3DCORE_SWITCH        134
+#define CLKCMU_DOUT_M2M_NOC               135
+#define CLKCMU_DOUT_M2M_JPEG              136
+#define CLKCMU_DOUT_M2M_GDC               137
+#define CLKCMU_DOUT_MIF1_NOCP             138
+#define CLKCMU_DOUT_MFC_NOC               139
+#define CLKCMU_DOUT_MIF0_NOCP             140
+#define CLKCMU_DOUT_NOCL0_NOC             141
+#define CLKCMU_DOUT_NOCL1A_NOC            142
+#define CLKCMU_DOUT_RGBP_NOC              143
+#define CLKCMU_DOUT_YUVP_NOC              144
+#define CLKCMU_DOUT_ALIVE_NOC             145
+#define CLKCMU_DOUT_CSIS_DCPHY            146
+#define CLKCMU_DOUT_CSIS_OIS              147
+#define CLKCMU_DOUT_ICPU_NOCD_0           148
+#define CLKCMU_DOUT_ICPU_NOCD_1           149
+#define CLKCMU_DOUT_GNPU0_NOC             150
+#define CLKCMU_DOUT_GNPU0_XMAA            151
+#define CLKCMU_DOUT_SDMA_NOC              152
+#define CLKCMU_DOUT_DNC_HTU               153
+#define CLKCMU_DOUT_DNC_NOC               154
+#define CLKCMU_DOUT_PSP_NOC               155
+#define CLKCMU_DOUT_G3D_NOCP              156
+#define CLKCMU_DOUT_USI_NOC               157
+#define CLKCMU_DOUT_USI_IP                158
+#define CLKCMU_DOUT_CPUCL0_DBG_NOC        159
+#define CLKCMU_DOUT_NOCL1B_NOC            160
+#define CLKCMU_DOUT_CPUCL2_SWITCH         161
+#define CLKCMU_DOUT_CMU_BOOST_MIF1        162
+#define CLKCMU_DOUT_CSTAT_MCSC            163
+#define CLKCMU_DOUT_G3D_HTU               164
+#define CLK_GOUT_CLKCMU_AUD_CPU            165
+#define CLK_GOUT_CLKCMU_AUD_NOC            166
+#define CLK_GOUT_CLKCMU_CPUCL0_SWITCH      167
+#define CLK_GOUT_CLKCMU_CPUCL0_NOCP        168
+#define CLK_GOUT_CLKCMU_DSU_SWITCH         169
+#define CLK_GOUT_CLKCMU_CPUCL1_SWITCH      170
+#define CLK_GOUT_CLKCMU_CIS_CLK0           171
+#define CLK_GOUT_CLKCMU_CIS_CLK1           172
+#define CLK_GOUT_CLKCMU_CIS_CLK2           173
+#define CLK_GOUT_CLKCMU_CIS_CLK3           174
+#define CLK_GOUT_CLKCMU_CIS_CLK4           175
+#define CLK_GOUT_CLKCMU_CMU_BOOST_TOP      176
+#define CLK_GOUT_CLKCMU_CMU_BOOST          177
+#define CLK_GOUT_CLKCMU_CMU_BOOST_CPU      178
+#define CLK_GOUT_CLKCMU_CMU_BOOST_MIF0     179
+#define CLK_GOUT_CLKCMU_CSIS_NOC           180
+#define CLK_GOUT_CLKCMU_CSTAT_NOC          181
+#define CLK_GOUT_CLKCMU_CSTAT_BYRP         182
+#define CLK_GOUT_CLKCMU_DPU_NOC            183
+#define CLK_GOUT_CLKCMU_G3DCORE_SWITCH     184
+#define CLK_GOUT_CLKCMU_HSI_NOC            185
+#define CLK_GOUT_CLKCMU_HSI_UFS_EMBD       186
+#define CLK_GOUT_CLKCMU_M2M_NOC            187
+#define CLK_GOUT_CLKCMU_M2M_JPEG           188
+#define CLK_GOUT_CLKCMU_M2M_GDC            189
+#define CLK_GOUT_CLKCMU_MIF1_NOCP          190
+#define CLK_GOUT_CLKCMU_MFC_NOC            191
+#define CLK_GOUT_CLKCMU_MIF0_NOCP          192
+#define CLK_GOUT_CLKCMU_NOCL0_NOC          193
+#define CLK_GOUT_CLKCMU_NOCL1A_NOC         194
+#define CLK_GOUT_CLKCMU_PERIC_NOC          195
+#define CLK_GOUT_CLKCMU_PERIC_MMC_CARD     196
+#define CLK_GOUT_CLKCMU_PERIC_IP           197
+#define CLK_GOUT_CLKCMU_RGBP_NOC           198
+#define CLK_GOUT_CLKCMU_USB_NOC            199
+#define CLK_GOUT_CLKCMU_USB_USB20DRD       200
+#define CLK_GOUT_CLKCMU_YUVP_NOC           201
+#define CLK_GOUT_CLKCMU_ALIVE_NOC          202
+#define CLK_GOUT_CLKCMU_CSIS_DCPHY         203
+#define CLK_GOUT_CLKCMU_CSIS_OIS           204
+#define CLK_GOUT_AP2CP_SHARED0_CLK         205
+#define CLK_GOUT_AP2CP_SHARED1_CLK         206
+#define CLK_GOUT_AP2CP_SHARED2_CLK         207
+#define CLK_GOUT_AP2CP_HISPEEDY_CLK        208
+#define CLK_GOUT_CLKCMU_ICPU_NOCD_0        209
+#define CLK_GOUT_CLKCMU_ICPU_NOCD_1        210
+#define CLK_GOUT_CLKCMU_GNPU0_NOC          211
+#define CLK_GOUT_CLKCMU_GNPU0_XMAA         212
+#define CLK_GOUT_CLKCMU_SDMA_NOC           213
+#define CLK_GOUT_CLKCMU_DNC_HTU            214
+#define CLK_GOUT_CLKCMU_DNC_NOC            215
+#define CLK_GOUT_CLKCMU_PSP_NOC            216
+#define CLK_GOUT_CLKCMU_PERIS_GIC          217
+#define CLK_GOUT_CLKCMU_PERIS_NOC          218
+#define CLK_GOUT_CLKCMU_G3D_NOCP           219
+#define CLK_GOUT_CLKCMU_USI_NOC            220
+#define CLK_GOUT_CLKCMU_USI_IP             221
+#define CLK_GOUT_CLKCMU_CPUCL0_DBG_NOC     222
+#define CLK_GOUT_CLKCMU_MIF0_SWITCH        223
+#define CLK_GOUT_CLKCMU_MIF1_SWITCH        224
+#define CLK_GOUT_CLKCMU_NOCL1B_NOC         225
+#define CLK_GOUT_CLKCMU_CPUCL2_SWITCH      226
+#define CLK_GOUT_CLKCMU_CMU_BOOST_MIF1     227
+#define CLK_GOUT_CLKCMU_CSTAT_MCSC         228
+#define CLK_GOUT_CLKCMU_G3D_HTU            229
+
+/* CMU_PERIC */
+#define CLK_MOUT_PERIC_IP_USER             1
+#define CLK_MOUT_PERIC_MMC_CARD_USER       2
+#define CLK_MOUT_PERIC_NOC_USER            3
+#define CLK_MOUT_PERIC_I2C                 4
+#define CLK_MOUT_PERIC_UART_DBG            5
+#define CLK_MOUT_PERIC_USI00               6
+#define CLK_MOUT_PERIC_USI01               7
+#define CLK_MOUT_PERIC_USI02               8
+#define CLK_MOUT_PERIC_USI03               9
+#define CLK_MOUT_PERIC_USI04               10
+#define CLK_MOUT_PERIC_USI09_USI_OIS       11
+#define CLK_MOUT_PERIC_USI10_USI_OIS       12
+#define CLK_DOUT_PERIC_NOCP                13
+#define CLK_DOUT_PERIC_UART_DBG            14
+#define CLK_DOUT_PERIC_USI00_USI           15
+#define CLK_DOUT_PERIC_USI01_USI           16
+#define CLK_DOUT_PERIC_USI02_USI           17
+#define CLK_DOUT_PERIC_USI03_USI           18
+#define CLK_DOUT_PERIC_USI04_USI           19
+#define CLK_DOUT_PERIC_USI09_USI_OIS       20
+#define CLK_DOUT_PERIC_USI10_USI_OIS       21
+#define CLK_DOUT_PERIC_USI_I2C             22
+#define CLK_GOUT_PERIC_CMU_PERIC_PCLK      23
+#define CLK_GOUT_PERIC_SYSREG_PERIC_PCLK   24
+#define CLK_GOUT_PERIC_UART_DBG_PERIC_PCLK 25
+#define CLK_GOUT_PERIC_USI_PERIC_PCLK      26
+#define CLK_GOUT_PERIC_MMC_CARD_SDCLKIN	   27
+#define CLK_GOUT_PERIC_D_TZPC_PERIC_PCLK   28
+#define CLK_GOUT_PERIC_GPIO_PERIC_PCLK     29
+#define CLK_GOUT_PERIC_GPIO_PERICMMC_PCLK  30
+#define CLK_GOUT_PERIC_I3C00_OIS_I_PCLK    31
+#define CLK_GOUT_PERIC_MMC_CARD_I_ACLK     32
+#define CLK_GOUT_PERIC_PDMA_PERIC_ACLK_PDMA0 33
+#define CLK_GOUT_PERIC_PPMU_D_PERIC_ACLK   34
+#define CLK_GOUT_PERIC_PPMU_D_PERIC_PCLK   35
+#define CLK_GOUT_PERIC_QE_D_PDMA_ACLK      36
+#define CLK_GOUT_PERIC_QE_D_PDMA_PCLK      37
+#define CLK_GOUT_PERIC_QE_D_SPDMA_ACLK     38
+#define CLK_GOUT_PERIC_QE_D_SPDMA_PCLK     39
+#define CLK_GOUT_PERIC_S2MPU_S0_PERIC_CLK  40
+#define CLK_GOUT_PERIC_S2MPU_S0_PMMU0_PERIC_CLK 41
+#define CLK_GOUT_PERIC_S2PC_PERIC_PCLK     42
+#define CLK_GOUT_PERIC_SPC_PERIC_PCLK      43
+#define CLK_GOUT_PERIC_SPDMA_PERIC_ACLK_PDMA1 44
+#define CLK_GOUT_PERIC_USI00_I2C_PCLK  45
+#define CLK_GOUT_PERIC_USI01_I2C_PCLK  46
+#define CLK_GOUT_PERIC_USI01_USI_PCLK  47
+#define CLK_GOUT_PERIC_USI02_I2C_PCLK  48
+#define CLK_GOUT_PERIC_USI02_USI_PCLK  49
+#define CLK_GOUT_PERIC_USI03_I2C_PCLK  50
+#define CLK_GOUT_PERIC_USI03_USI_PCLK  51
+#define CLK_GOUT_PERIC_USI04_I2C_PCLK  52
+#define CLK_GOUT_PERIC_USI04_USI_PCLK  53
+#define CLK_GOUT_PERIC_USI05_I2C_PCLK  54
+#define CLK_GOUT_PERIC_USI09_USI_OIS_PCLK 55
+#define CLK_GOUT_PERIC_USI10_USI_OIS_PCLK 56
+#define CLK_GOUT_PERIC_VGEN_D_PDMA_CLK 57
+#define CLK_GOUT_PERIC_VGEN_D_SPDMA_CLK 58
+#define CLK_GOUT_PERIC_VGEN_LITE_D_PERIC_CLK 59
+#define CLK_GOUT_PERIC_UART_DBG_IPCLK  60
+#define CLK_GOUT_PERIC_USI00_USI_IPCLK 61
+#define CLK_GOUT_PERIC_USI01_USI_IPCLK 62
+#define CLK_GOUT_PERIC_USI02_USI_IPCLK 63
+#define CLK_GOUT_PERIC_USI03_USI_IPCLK 64
+#define CLK_GOUT_PERIC_USI04_USI_IPCLK 65
+#define CLK_GOUT_PERIC_USI09_USI_OIS_IPCLK 66
+#define CLK_GOUT_PERIC_USI10_USI_OIS_IPCLK 67
+#define CLK_GOUT_PERIC_I3C00_OIS_I_SCLK 68
+#define CLK_GOUT_PERIC_USI00_I2C_IPCLK 69
+#define CLK_GOUT_PERIC_USI01_I2C_IPCLK 70
+#define CLK_GOUT_PERIC_USI02_I2C_IPCLK 71
+#define CLK_GOUT_PERIC_USI03_I2C_IPCLK 72
+#define CLK_GOUT_PERIC_USI04_I2C_IPCLK 73
+#define CLK_GOUT_PERIC_USI05_I2C_IPCLK 74
+
+#endif /* _DT_BINDINGS_CLOCK_EXYNOS8855_H */
-- 
2.34.1


