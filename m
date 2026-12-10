Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884689;
	b=lDS4LV6r5gf/Cp8DJJuXvHVd1gSnJnCuatrzARABLHjIYXiNFgesNPOZ/EVcRCZgKNN3
	 OKf69abXg3GMCfNtqkwIIa08n67HQie8G5eh83oo6AYDF2LR7SUlq66ID8GbtJlgGWMy5
	 ch/W3nN+f64PvWhYqcAd41FuOdxGECi0atWlPDUmsuB+l/YW0jEfWe5BanVDHGmX+lp8a
	 1Rc5bdE4VBWmWHUtA7qGLE4tBSMMjPXyikJB9RElbuOkYzkvLc20qca+Pa+ojMwTNRqXi
	 vzvEMeFB+magjBEVNUhVqQt4SyCvHMZnMBdZtFmpdjVeFBpmT7ZsoT2EdR3/jIvvYNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884689;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 X-Hop-Count:X-CMS-RootMailID:References;
	bh=ymecoWk1ce61wrr6q9yw97xXMpncd3ZhFzOvCkc5T+s=;
	b=sc4GQmgTl2WdRmv2eYql+3RYPKXrYqrtA1KOHzcmSUmdt8+3CzZHlrbmjul0C70c9SJp
	 pD0dikMQPm/OCKHAfDe8sgZBrcqwOgSUDN6Cr/GbcfkEbqn/v5JmGRLHBKIT6y+332uc7
	 xVB4EN271D1du+69pen7Hx0K64Oqxj751eiEqUrZb/mM+mO2WkEYvgoLpxnH/mmQRbXYL
	 GRlTjRmtPdfhB2eKWVi3AkfBSzcIem/ZRkyVBgqBmFbdEO4HD+6eAwMfaQFxkTiVe+bJl
	 Go3KxqGR9iWZ/U7tX6GcsGmYfOmMdLv1688B1Wk9SiuUUsggqbJMLiw2gzGdQ/iC/FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=LHxh4MzH;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017C5606A327
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 06:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 017C5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=LHxh4MzH
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261210063806epoutp0137a3797209ac68da560908cfb316ffe9~v0RoQLBDK0638806388epoutp01U
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 06:38:06 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261210063806epoutp0137a3797209ac68da560908cfb316ffe9~v0RoQLBDK0638806388epoutp01U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796884686;
	bh=ymecoWk1ce61wrr6q9yw97xXMpncd3ZhFzOvCkc5T+s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LHxh4MzHTV+7kOFc/xKvqAv14GG1UV+0/tSgp3QWRIAAZdsyPs0Pvlwee9QnnpN33
	 o+iDK7P1mHVTb4j56DTXxTIrZlLi/R+E9upzhdoAE+qEuszTATLazVi38VZBWUo75J
	 oH8eKp8YnAeZh2rSQg3dZfUNja7Vf2WBKLSswsWw=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261210063805epcas5p21d6089011cdb531466ed37cc7fe1250e~v0RnoEKEl1191811918epcas5p2s;
	Thu, 10 Dec 2026 06:38:05 +0000 (GMT)
Received: from epcpadp2new (unknown [182.195.40.142]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jlNLj3bRQz6B9mM; Thu, 10 Dec
	2026 06:38:05 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261210063254epcas5p46fe18f0f8041af475515691d52a62fc7~v0NFtFZri2763627636epcas5p44;
	Thu, 10 Dec 2026 06:32:54 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063251epsmtip10b00133b4cdfab69b4f3251763391758~v0NDICL592262822628epsmtip1E;
	Thu, 10 Dec 2026 06:32:51 +0000 (GMT)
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
Subject: [PATCH v5 03/14] dt-bindings: clock: exynos8855: add hsi clock
 definitions
Date: Thu, 10 Dec 2026 12:20:12 +0530
Message-Id: <1344199921.121796884685498.JavaMail.epsvc@epcpadp2new>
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
X-CMS-MailID: 20261210063254epcas5p46fe18f0f8041af475515691d52a62fc7
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261210063254epcas5p46fe18f0f8041af475515691d52a62fc7
References: <20261210065023.3056582-1-raghav.s@samsung.com>
	<CGME20261210063254epcas5p46fe18f0f8041af475515691d52a62fc7@epcas5p4.samsung.com>

Add device tree clock binding definitions for CMU_HSI

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 .../clock/samsung,exynos8855-clock.yaml       | 21 +++++++++++++++++++
 .../dt-bindings/clock/samsung,exynos8855.h    | 18 ++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
index 23b31ddcf1e2..3e7f1b8224d6 100644
--- a/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
+++ b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
@@ -28,6 +28,7 @@ description: |
 properties:
   compatible:
     enum:
+      - samsung,exynos8855-cmu-hsi
       - samsung,exynos8855-cmu-peric
       - samsung,exynos8855-cmu-peris
       - samsung,exynos8855-cmu-top
@@ -52,6 +53,26 @@ properties:
       Phandle to system registers interface.
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,exynos8855-cmu-hsi
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: External reference clock (76.8 MHz)
+            - description: CMU_HSI NOC clock (from CMU_TOP)
+            - description: CMU_HSI UFS_EMBD clock (from CMU_TOP)
+
+        clock-names:
+          items:
+            - const: oscclk
+            - const: bus
+            - const: ufs_embd
+
   - if:
       properties:
         compatible:
diff --git a/include/dt-bindings/clock/samsung,exynos8855.h b/include/dt-bindings/clock/samsung,exynos8855.h
index caaa9676a81b..719b3e9a7965 100644
--- a/include/dt-bindings/clock/samsung,exynos8855.h
+++ b/include/dt-bindings/clock/samsung,exynos8855.h
@@ -334,4 +334,22 @@
 #define CLK_GOUT_PERIS_SPC_PERIS_PCLK     15
 #define CLK_GOUT_PERIS_TMU_PCLK           16
 
+/* CMU_HSI */
+#define CLK_MOUT_HSI_NOC_USER              1
+#define CLK_MOUT_HSI_UFS_EMBD_USER         2
+#define CLK_GOUT_HSI_CMU_HSI_PCLK          3
+#define CLK_GOUT_HSI_SYSREG_HSI_PCLK       4
+#define CLK_GOUT_HSI_UFS_EMBD_ACLK_HSI     5
+#define CLK_GOUT_HSI_D_TZPC_HSI_PCLK       6
+#define CLK_GOUT_HSI_ECU_HSI_PCLK          7
+#define CLK_GOUT_HSI_GPIO_HSI_UFS_PCLK     8
+#define CLK_GOUT_HSI_PPMU_D_HSI_ACLK       9
+#define CLK_GOUT_HSI_PPMU_D_HSI_PCLK       10
+#define CLK_GOUT_HSI_S2MPU_S0_HSI_CLK      11
+#define CLK_GOUT_HSI_S2MPU_S0_PMMU0_HSI_CLK 12
+#define CLK_GOUT_HSI_S2PC_HSI_PCLK          13
+#define CLK_GOUT_HSI_SPC_HSI_PCLK           14
+#define CLK_GOUT_HSI_UFS_EMBD_I_FMP_CLK     15
+#define CLK_GOUT_HSI_UFS_EMBD_UNIPRO_HSI    16
+
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS8855_H */
-- 
2.34.1


