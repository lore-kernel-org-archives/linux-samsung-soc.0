Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310785;
	b=SaEioV0G7r3uDeO4T/m9xKvZxTxTktaDtC+QIE2F1odV0Dul+6/FexDDkfFbJKH08u6l
	 CtUt+CG1SpMRNU6J46vYSO3ATF6l5F+joiccCvxBM0QeSh8silJLDgZ2r0GZz0+0GLv4k
	 qSmWzht2h8fHUw3GDECx8e2LlLIADMduDTStSS2JjQ6lRSv1cJZKfcppdeTw5Z9dNPqGc
	 GtCQekg0og7hnWULjDLGD4WpWtmfdZ5kTZ8jZPFUWUsFu1NSyTRxhAHuFgjRRqT50Z+ib
	 payDb4luNmTSMPOfv9FkqELEjpNmIZxQm8IayyxxFOUgy4UqHTKvwmFFgc2risbeR4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310785;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 X-Hop-Count:X-CMS-RootMailID:References;
	bh=7khDgVk4tNRziNMY5QAGkKQIuiGOralDj9PnWbNKwrk=;
	b=Lr4wUjS2agW6uv6eiLmPLNp4WAArLM/RyGiLu/hoROBgEBRxisseJzzc3J4eymSQt21o
	 XMpCVutsHrsdDnnMaxjv9TqAOxUwm6bmJMpN/MnFMyP3cxTuvQ64/efAB1LHwdZ5K9YwN
	 gPIcWwUwjMAz/CtNKW8plM2ODSQ4UyvjqlvtDmRWX/UE0mMeplMo2Ok8o2W/l/bSOP7hz
	 F5OzySEaur8Bt3YTCXUqgaE23OC2rtruZ1L7FyQYR/dIN96oKxW/diWeQPusNIh6Kr1vV
	 59SQBbroDMk1fLFfOGf0n4BCQAyoOepVx0TXyeYLMo3rXxQ5n4M+My42BtlMAngfsIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=kezRDVR7;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F20606A32F
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 15:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F20606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=kezRDVR7
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261203151303epoutp0403d1d51458f3f35cd91976bac08e49d9~txyPgLhyG3194531945epoutp04-
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 15:13:03 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261203151303epoutp0403d1d51458f3f35cd91976bac08e49d9~txyPgLhyG3194531945epoutp04-
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796310783;
	bh=7khDgVk4tNRziNMY5QAGkKQIuiGOralDj9PnWbNKwrk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kezRDVR7oooDaaGJx9BGUPrqSVCu4y6/sV+Kf+/wAIdz7h/eqPqq1snoNEHqjprf/
	 BFRM7egTZnqpoN8eUjBoPt/BLx/GNrzUpvwj0R3++8O1K4hGLtPq7owTlofXAYQuCJ
	 i9hbOHVnugVs/R9Kb2re51pQznprtEWYYyG3gwXs=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261203151302epcas5p111b1101ad1854ffd8f6e17bc40e43568~txyOns3xq2111321113epcas5p11;
	Thu,  3 Dec 2026 15:13:02 +0000 (GMT)
Received: from epcpadp2new (unknown [182.195.40.142]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jgJ6629p1z3hhT7; Thu,  3 Dec
	2026 15:13:02 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261203145322epcas5p36e801a7df36ff9031d57cd259ac777ae~txhEH1aRi0583205832epcas5p3u;
	Thu,  3 Dec 2026 14:53:22 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203145319epsmtip1b3bb6116806d21626a0e848e2e14db7c~txhBPy-OG3161331613epsmtip1R;
	Thu,  3 Dec 2026 14:53:19 +0000 (GMT)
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
Subject: [PATCH v4 04/14] dt-bindings: clock: exynos8855: add usb clock
 definitions
Date: Thu,  3 Dec 2026 20:40:36 +0530
Message-Id: <1653986196.21796310782299.JavaMail.epsvc@epcpadp2new>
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
X-CMS-MailID: 20261203145322epcas5p36e801a7df36ff9031d57cd259ac777ae
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261203145322epcas5p36e801a7df36ff9031d57cd259ac777ae
References: <20261203151046.1562399-1-raghav.s@samsung.com>
	<CGME20261203145322epcas5p36e801a7df36ff9031d57cd259ac777ae@epcas5p3.samsung.com>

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
index 21928235d131..c68a64eb35c5 100644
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
   - "#clock-cells"
diff --git a/include/dt-bindings/clock/samsung,exynos8855.h b/include/dt-bindings/clock/samsung,exynos8855.h
index 164d93de4654..b14e6d36bffb 100644
--- a/include/dt-bindings/clock/samsung,exynos8855.h
+++ b/include/dt-bindings/clock/samsung,exynos8855.h
@@ -371,4 +371,26 @@
 #define CLK_GOUT_HSI_UFS_EMBD_IPCLKPORT_I_FMP_CLK 15
 #define CLK_GOUT_HSI_UFS_EMBD_UNIPRO_HSI       16
 
+/* CMU_USB */
+#define CLK_MOUT_USB_NOC_USER              1
+#define CLK_MOUT_USB_USB20DRD              2
+#define CLK_MOUT_USB_USB20DRD_USER         3
+#define CLK_DOUT_USB_NOC_DIV3              4
+#define CLK_GOUT_USB_CMU_USB_PCLK          5
+#define CLK_GOUT_USB_SYSREG_USB_PCLK       6
+#define CLK_GOUT_USB_D_TZPC_USB_IPCLKPORT_PCLK   7
+#define CLK_GOUT_USB_PPMU_D_USB_IPCLKPORT_ACLK   8
+#define CLK_GOUT_USB_PPMU_D_USB_IPCLKPORT_PCLK   9
+#define CLK_GOUT_USB_S2MPU_S0_PMMU0_USB_IPCLKPORT_CLK 10
+#define CLK_GOUT_USB_S2MPU_S0_USB_IPCLKPORT_CLK  11
+#define CLK_GOUT_USB_S2PC_USB_IPCLKPORT_PCLK     12
+#define CLK_GOUT_USB_SPC_USB_IPCLKPORT_PCLK      13
+#define CLK_GOUT_USB_URAM_IPCLKPORT_ACLK         14
+#define CLK_GOUT_USB_USB20DRD_TOP_IPCLKPORT_I_EUSB_CTRL_PCLK 15
+#define CLK_GOUT_USB_USB20DRD_TOP_IPCLKPORT_I_USBLINK_ACLK 16
+#define CLK_GOUT_USB_USB20DRD_TOP_IPCLKPORT_I_USBSUBCTL_APB_PCLK 17
+#define CLK_GOUT_USB_AS_APB_EUSBPHY_USB_IPCLKPORT_PCLKM 18
+#define CLK_GOUT_USB_USB20DRD_TOP_IPCLKPORT_I_EUSB_APB_CLK 19
+#define CLK_GOUT_USB_USB20DRD_TOP_IPCLKPORT_I_USB20DRD_REF_CLK_40 20
+
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS8855_H */
-- 
2.34.1


