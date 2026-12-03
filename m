Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310733;
	b=feZkhkSOmWHIVtfBhI8BNYkZ2DZ8QatJlfAe+YDAxegkDvr0n1PE7aV2knR+I/mAk4Ro
	 fz5S5ZKRtoJrRiFTsxCqPSDv9w0ByBBmBqXd0HlCT0JlX7VQ3mXvhcYz5EQLpKAUH/SDK
	 tAtCVht0yHWcnV72/PZL5xki4qOAAuNo/IqIOst5/FOnQzNxuFi+GQcbmby7oAQFAwHQc
	 TEx4Xt8lx86yGIWoHgbbKN6/J45/WtC3nLa7PPoPPbkprp+/ViwKg7CG4fwnpbUez8DOE
	 UQEqQEAeB96YY6i/PkLdO5x7AB/2xxrarP6NKOiFth0Rn7Vg5Stb/aMN4O6tSnC0PGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310733;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=U9zIaoiX+cX4RmlHVNBbm0gJQFXAnLKZJ8Kqlp/gphk=;
	b=RWlKjeC7nBqw933jTOYBLOjSemCUa8YmBpKTzmlB71sx6yXVYdaowqdvBXUnYWGL8gH6
	 cTKFlxS8D4FtTn2go/cG0oivhcWOEFqhONR4s3VxCzmm/UXKpO+Q/x7S9KNfVolwQKW0k
	 Fkit2d8y4h3YCsAR8JK2J6mgcsQ3LuAsp3jfo90Y4LNp19/uuCrcuI9HC9ts9hsLauDiK
	 PFr4N98aTa+xm85sIQkHn5XzPdB+q1CS3tobIMAOefMs26J+pbw2FI30+w+CUB3mYL4A3
	 UlreuN2PnmVZwU9yXdyvDWznhnyUQWscWMEm+lV5rknmRU8jk2wMUHOtpxdXxzqk/LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=TTXbc0OA;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F784606A32C
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 15:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F784606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=TTXbc0OA
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261203151210epoutp03955c69344208f22516e9dbb8ee8c1854~txxes8E4x2198921989epoutp039
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 15:12:10 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261203151210epoutp03955c69344208f22516e9dbb8ee8c1854~txxes8E4x2198921989epoutp039
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796310730;
	bh=U9zIaoiX+cX4RmlHVNBbm0gJQFXAnLKZJ8Kqlp/gphk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=TTXbc0OA0+pbOs1LrFqPNOczjWrASQO25hchm7C+7q76oDTNDL1jKKbtj8xFIolSH
	 a6y/Kl3NdQq3tDURvBLtxZwVoNkCTyobft/J4X+5slWod4B85YDmiwapt7VUv64CfI
	 nD2SOK+5gaw+/cLJGlKHAaTNXzJddLBJT8LcWgXg=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261203151209epcas5p3301041a607481270292ef53ef3e02f0c~txxd0Rw9E2044620446epcas5p3M;
	Thu,  3 Dec 2026 15:12:09 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.86]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jgJ546qQDz2SSKb; Thu,  3 Dec
	2026 15:12:08 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261203145339epcas5p27cf8fb949b914b019a1ea9659814497b~txhTcLd3U0457004570epcas5p2v;
	Thu,  3 Dec 2026 14:53:39 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203145336epsmtip13addde6bfa13533803768372d51aa304~txhREqYLF3228032280epsmtip16;
	Thu,  3 Dec 2026 14:53:36 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v4 10/14] clk: samsung: exynos8855: add block usb clock
 support
Date: Thu,  3 Dec 2026 20:40:42 +0530
Message-Id: <20261203151046.1562399-11-raghav.s@samsung.com>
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
X-CMS-MailID: 20261203145339epcas5p27cf8fb949b914b019a1ea9659814497b
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261203145339epcas5p27cf8fb949b914b019a1ea9659814497b
References: <20261203151046.1562399-1-raghav.s@samsung.com>
	<CGME20261203145339epcas5p27cf8fb949b914b019a1ea9659814497b@epcas5p2.samsung.com>

Register compatible and cmu_info data to support clocks.
CMU_USB, this provides clocks for USB

Co-developed-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 drivers/clk/samsung/clk-exynos8855.c | 205 +++++++++++++++++++++++++++
 1 file changed, 205 insertions(+)

diff --git a/drivers/clk/samsung/clk-exynos8855.c b/drivers/clk/samsung/clk-exynos8855.c
index 53f25b15965d..86873436055b 100644
--- a/drivers/clk/samsung/clk-exynos8855.c
+++ b/drivers/clk/samsung/clk-exynos8855.c
@@ -20,11 +20,13 @@
 #define CLKS_NR_PERIC	(CLK_GOUT_PERIC_USI05_I2C_IPCLKPORT_IPCLK + 1)
 #define CLKS_NR_PERIS	(CLK_GOUT_PERIS_TMU_IPCLKPORT_PCLK + 1)
 #define CLKS_NR_TOP	(CLK_GOUT_CLKCMU_G3D_HTU + 1)
+#define CLKS_NR_USB	(CLK_GOUT_USB_USB20DRD_TOP_IPCLKPORT_I_USB20DRD_REF_CLK_40 + 1)
 
 #define EXYNOS8855_HSI_GATE_DBG_OFFSET		0x2000
 #define EXYNOS8855_PERIS_GATE_DBG_OFFSET	0x2004
 #define EXYNOS8855_PERIC_GATE_DBG_OFFSET	0x2024
 #define EXYNOS8855_TOP_GATE_DBG_OFFSET		0x20A0
+#define EXYNOS8855_USB_GATE_DBG_OFFSET		0x2004
 
 #define EXYNOS8855_DRCG_EN_OFFSET	0x104
 #define EXYNOS8855_MEMCLK_OFFSET	0x108
@@ -2503,6 +2505,206 @@ static const struct samsung_cmu_info hsi_cmu_info __initconst = {
 	.memclk_offset          = EXYNOS8855_MEMCLK_OFFSET,
 };
 
+/* ---- CMU_USB --------------------------------------------------------- */
+
+/* Register Offset definitions for CMU_USB (0x13000000) */
+
+#define PLL_CON0_MUX_CLKCMU_USB_NOC_USER	0x0600
+#define PLL_CON1_MUX_CLKCMU_USB_NOC_USER	0x0604
+#define PLL_CON0_MUX_CLKCMU_USB_USB20DRD_USER	0x0610
+#define PLL_CON1_MUX_CLKCMU_USB_USB20DRD_USER	0x0614
+#define CMU_USB_CONTROLLER_OPTION0_CMU_CTRL	0x0800
+#define CLKOUT_CON_CMU_USB_CLKOUT0		0x0810
+#define CLK_CON_MUX_CLK_USB_USB20DRD		0x1000
+#define CLK_CON_DIV_CLK_USB_NOC_DIV3		0x1800
+#define CLK_CON_GAT_BLK_USB_UID_CMU_USB_IPCLKPORT_PCLK		0x2000
+#define CLK_CON_GAT_BLK_USB_UID_D_TZPC_USB_IPCLKPORT_PCLK	0x2004
+#define CLK_CON_GAT_BLK_USB_UID_PPMU_D_USB_IPCLKPORT_ACLK	0x200c
+#define CLK_CON_GAT_BLK_USB_UID_PPMU_D_USB_IPCLKPORT_PCLK	0x2010
+#define CLK_CON_GAT_BLK_USB_UID_S2MPU_S0_PMMU0_USB_IPCLKPORT_CLK	0x201c
+#define CLK_CON_GAT_BLK_USB_UID_S2MPU_S0_USB_IPCLKPORT_CLK	0x2020
+#define CLK_CON_GAT_BLK_USB_UID_S2PC_USB_IPCLKPORT_PCLK		0x2024
+#define CLK_CON_GAT_BLK_USB_UID_SPC_USB_IPCLKPORT_PCLK		0x202c
+#define CLK_CON_GAT_BLK_USB_UID_SYSREG_USB_IPCLKPORT_PCLK	0x2030
+#define CLK_CON_GAT_BLK_USB_UID_URAM_IPCLKPORT_ACLK		0x2034
+#define CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_EUSB_CTRL_PCLK	0x2038
+#define CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USBLINK_ACLK	0x203c
+#define CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USBSUBCTL_APB_PCLK	0x2040
+#define CLK_CON_GAT_BLK_USB_UID_AS_APB_EUSBPHY_USB_IPCLKPORT_PCLKM	0x2050
+#define CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_EUSB_APB_CLK	0x2058
+#define CLK_CON_GAT_BLK_USB_UID_BLK_USB_FRC_OTP_DESERIAL_IPCLKPORT_I_CLK	0x205c
+#define CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USB20DRD_REF_CLK_40	0x2060
+#define QCH_CON_CMU_USB_QCH		0x3000
+#define QCH_CON_D_TZPC_USB_QCH		0x3004
+#define QCH_CON_PPMU_D_USB_QCH		0x3010
+#define QCH_CON_S2MPU_S0_PMMU0_USB_QCH_S0	0x3014
+#define QCH_CON_S2MPU_S0_USB_QCH_S0		0x301c
+#define QCH_CON_S2PC_USB_QCH		0x3020
+#define QCH_CON_SPC_USB_QCH		0x302c
+#define QCH_CON_SYSREG_USB_QCH		0x3030
+#define QCH_CON_USB20DRD_TOP_QCH_S_EUSBCTL	0x303c
+#define QCH_CON_USB20DRD_TOP_QCH_S_SUBCTRL	0x3040
+#define QCH_CON_USB20DRD_TOP_QCH_S_EUSBPHY	0x3048
+#define QCH_CON_USB20DRD_TOP_QCH_S_LINK		0x304c
+
+static const unsigned long usb_clk_regs[] __initconst = {
+	PLL_CON0_MUX_CLKCMU_USB_NOC_USER,
+	PLL_CON1_MUX_CLKCMU_USB_NOC_USER,
+	PLL_CON0_MUX_CLKCMU_USB_USB20DRD_USER,
+	PLL_CON1_MUX_CLKCMU_USB_USB20DRD_USER,
+	CMU_USB_CONTROLLER_OPTION0_CMU_CTRL,
+	CLKOUT_CON_CMU_USB_CLKOUT0,
+	CLK_CON_MUX_CLK_USB_USB20DRD,
+	CLK_CON_DIV_CLK_USB_NOC_DIV3,
+	CLK_CON_GAT_BLK_USB_UID_CMU_USB_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_USB_UID_D_TZPC_USB_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_USB_UID_PPMU_D_USB_IPCLKPORT_ACLK,
+	CLK_CON_GAT_BLK_USB_UID_PPMU_D_USB_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_USB_UID_S2MPU_S0_PMMU0_USB_IPCLKPORT_CLK,
+	CLK_CON_GAT_BLK_USB_UID_S2MPU_S0_USB_IPCLKPORT_CLK,
+	CLK_CON_GAT_BLK_USB_UID_S2PC_USB_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_USB_UID_SPC_USB_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_USB_UID_SYSREG_USB_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_USB_UID_URAM_IPCLKPORT_ACLK,
+	CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_EUSB_CTRL_PCLK,
+	CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USBLINK_ACLK,
+	CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USBSUBCTL_APB_PCLK,
+	CLK_CON_GAT_BLK_USB_UID_AS_APB_EUSBPHY_USB_IPCLKPORT_PCLKM,
+	CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_EUSB_APB_CLK,
+	CLK_CON_GAT_BLK_USB_UID_BLK_USB_FRC_OTP_DESERIAL_IPCLKPORT_I_CLK,
+	CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USB20DRD_REF_CLK_40,
+	QCH_CON_CMU_USB_QCH,
+	QCH_CON_D_TZPC_USB_QCH,
+	QCH_CON_PPMU_D_USB_QCH,
+	QCH_CON_S2MPU_S0_PMMU0_USB_QCH_S0,
+	QCH_CON_S2MPU_S0_USB_QCH_S0,
+	QCH_CON_S2PC_USB_QCH,
+	QCH_CON_SPC_USB_QCH,
+	QCH_CON_SYSREG_USB_QCH,
+	QCH_CON_USB20DRD_TOP_QCH_S_EUSBCTL,
+	QCH_CON_USB20DRD_TOP_QCH_S_SUBCTRL,
+	QCH_CON_USB20DRD_TOP_QCH_S_EUSBPHY,
+	QCH_CON_USB20DRD_TOP_QCH_S_LINK,
+};
+
+/* List of parent clocks for Muxes in CMU_USB */
+PNAME(mout_clkcmu_usb_noc_user_p) = { "oscclk", "dout_clkcmu_usb_noc" };
+PNAME(mout_clkcmu_usb_usb20drd_user_p) = { "oscclk", "dout_clkcmu_usb_usb20drd" };
+PNAME(mout_clk_usb_usb20drd_p) = { "oscclk_usb_link", "mout_clkcmu_usb_usb20drd_user" };
+
+static const struct samsung_mux_clock usb_mux_clks[] __initconst = {
+	MUX(CLK_MOUT_USB_NOC_USER, "mout_clkcmu_usb_noc_user",
+	    mout_clkcmu_usb_noc_user_p, PLL_CON0_MUX_CLKCMU_USB_NOC_USER, 4, 1),
+	MUX(CLK_MOUT_USB_USB20DRD_USER, "mout_clkcmu_usb_usb20drd_user",
+	    mout_clkcmu_usb_usb20drd_user_p, PLL_CON0_MUX_CLKCMU_USB_USB20DRD_USER, 4, 1),
+	MUX(CLK_MOUT_USB_USB20DRD, "mout_clk_usb_usb20drd",
+	    mout_clk_usb_usb20drd_p, CLK_CON_MUX_CLK_USB_USB20DRD, 0, 1),
+};
+
+static const struct samsung_div_clock usb_div_clks[] __initconst = {
+	DIV(CLK_DOUT_USB_NOC_DIV3, "dout_clkcmu_usb_noc_div3",
+	    "mout_clkcmu_usb_noc_user", CLK_CON_DIV_CLK_USB_NOC_DIV3,
+	    0, 4),
+};
+
+static const struct samsung_gate_clock usb_gate_clks[] __initconst = {
+	GATE(CLK_GOUT_USB_CMU_USB_PCLK, "gout_usb_cmu_usb_pclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_CMU_USB_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_SYSREG_USB_PCLK, "gout_usb_sysreg_usb_pclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_SYSREG_USB_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_D_TZPC_USB_IPCLKPORT_PCLK,
+	     "gout_usb_d_tzpc_usb_ipclkport_pclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_D_TZPC_USB_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_PPMU_D_USB_IPCLKPORT_ACLK,
+	     "gout_usb_ppmu_d_usb_ipclkport_aclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_PPMU_D_USB_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_PPMU_D_USB_IPCLKPORT_PCLK,
+	     "gout_usb_ppmu_d_usb_ipclkport_pclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_PPMU_D_USB_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_S2MPU_S0_PMMU0_USB_IPCLKPORT_CLK,
+	     "gout_usb_s2mpu_s0_pmmu0_usb_ipclkport_clk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_S2MPU_S0_PMMU0_USB_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_S2MPU_S0_USB_IPCLKPORT_CLK,
+	     "gout_usb_s2mpu_s0_usb_ipclkport_clk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_S2MPU_S0_USB_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_S2PC_USB_IPCLKPORT_PCLK, "gout_usb_s2pc_usb_ipclkport_pclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_S2PC_USB_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_SPC_USB_IPCLKPORT_PCLK, "gout_usb_spc_usb_ipclkport_pclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_SPC_USB_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_URAM_IPCLKPORT_ACLK, "gout_usb_uram_ipclkport_aclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_URAM_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_USB20DRD_TOP_IPCLKPORT_I_EUSB_CTRL_PCLK,
+	     "gout_usb_usb20drd_top_ipclkport_i_eusb_ctrl_pclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_EUSB_CTRL_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_USB20DRD_TOP_IPCLKPORT_I_USBLINK_ACLK,
+	     "gout_usb_usb20drd_top_ipclkport_i_usblink_aclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USBLINK_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_USB20DRD_TOP_IPCLKPORT_I_USBSUBCTL_APB_PCLK,
+	     "gout_usb_usb20drd_top_ipclkport_i_usbsubctl_apb_pclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USBSUBCTL_APB_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_AS_APB_EUSBPHY_USB_IPCLKPORT_PCLKM,
+	     "gout_usb_as_apb_eusbphy_usb_ipclkport_pclkm",
+	     "dout_clkcmu_usb_noc_div3",
+	     CLK_CON_GAT_BLK_USB_UID_AS_APB_EUSBPHY_USB_IPCLKPORT_PCLKM,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_USB20DRD_TOP_IPCLKPORT_I_EUSB_APB_CLK,
+	     "gout_usb_usb20drd_top_ipclkport_i_eusb_apb_clk",
+	     "dout_clkcmu_usb_noc_div3",
+	     CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_EUSB_APB_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_USB20DRD_TOP_IPCLKPORT_I_USB20DRD_REF_CLK_40,
+	     "gout_usb_usb20drd_top_ipclkport_i_usb20drd_ref_clk_40",
+	     "mout_clk_usb_usb20drd",
+	     CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USB20DRD_REF_CLK_40,
+	     21, 0, 0),
+};
+
+static const struct samsung_cmu_info usb_cmu_info __initconst = {
+	.mux_clks               = usb_mux_clks,
+	.nr_mux_clks            = ARRAY_SIZE(usb_mux_clks),
+	.div_clks               = usb_div_clks,
+	.nr_div_clks            = ARRAY_SIZE(usb_div_clks),
+	.gate_clks              = usb_gate_clks,
+	.nr_gate_clks           = ARRAY_SIZE(usb_gate_clks),
+	.nr_clk_ids             = CLKS_NR_USB,
+	.clk_regs               = usb_clk_regs,
+	.nr_clk_regs            = ARRAY_SIZE(usb_clk_regs),
+	.sysreg_clk_regs	= dcrg_memclk_sysreg,
+	.nr_sysreg_clk_regs	= ARRAY_SIZE(dcrg_memclk_sysreg),
+	.clk_name               = "bus",
+	.auto_clock_gate        = true,
+	.gate_dbg_offset        = EXYNOS8855_USB_GATE_DBG_OFFSET,
+	.option_offset          = CMU_USB_CONTROLLER_OPTION0_CMU_CTRL,
+	.drcg_offset            = EXYNOS8855_DRCG_EN_OFFSET,
+	.memclk_offset          = EXYNOS8855_MEMCLK_OFFSET,
+};
+
 static int __init exynos8855_cmu_probe(struct platform_device *pdev)
 {
 	const struct samsung_cmu_info *info;
@@ -2527,6 +2729,9 @@ static const struct of_device_id exynos8855_cmu_of_match[] = {
 	}, {
 		.compatible = "samsung,exynos8855-cmu-top",
 		.data = &top_cmu_info,
+	}, {
+		.compatible = "samsung,exynos8855-cmu-usb",
+		.data = &usb_cmu_info,
 	},
 	{ }
 };
-- 
2.34.1

