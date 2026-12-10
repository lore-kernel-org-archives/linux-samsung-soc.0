Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884454;
	b=l9arXkAps4X66Us8ANkETMsVKOHQCkz7xPuu1hkUpxFKcPUkTtXl6RnJihROECqts9v+
	 6KNynwsu8Wl83VNly/hcxvCFH6a8caTumtMGI7Tv0ourdCDnUiJelexb7OED9m5S3ChLq
	 kYqZM1SX9qBbdHj1TXC+jpKDG+ZioHL0Nx/FMIeMhB3iWcQOlrRAjM3cqn58KULy41t/N
	 OC0GcWm2tAvXx55sL3sqDSKDZEcCVv4sohHygf0ZrmPd08XyKkVKDtlKgo40KbVZrsAtn
	 YimNPovxuymoUAEQuDZNtbCLx+E5+dDCGdIxslN+XviEPIdIrdcjsq3At7v/gTC8k8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884454;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=uzKy7JIZTzHxVmxEt+1RcD9vj2FAcSbP9TLaOpnuygU=;
	b=iiINabTgPOOHKqHuhJ9HFA7OHemFPxONy61DC9Lef8ZXdl5RvWPuqlYnTk7Tpe3z3v88
	 iDtW/isW098ezSEUb53D/gknPKgHtx/Diu3jjtY8pzjPEHJMhZZeVGi0WX+0lf1I/AZp1
	 Aag1mrNYeWJtff64tSZVY5GxBgmxhe5eq5ID7d8i1oJ+LdehsgGmGg3QT08lhs8O64XtI
	 59F1c/VvB1HwAqrXcmvVs2bxq8FeUSgYprxeW8gh1RnJ0y0iAr01Sf3TW2Qw0rCbz9C/5
	 EmSaO4uGRkuFgc77U0nvoFNf8UTQiTlxcgM0HlTslm3kB7mMOtsDalOrm532ZhIBhMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=SFra3TV6;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA5B606A690
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 06:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA5B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=SFra3TV6
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261210063411epoutp03b0de11d9183c36ea5260debfa0117658~v0ONU5-9l3160531605epoutp03E
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 06:34:11 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261210063411epoutp03b0de11d9183c36ea5260debfa0117658~v0ONU5-9l3160531605epoutp03E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796884451;
	bh=uzKy7JIZTzHxVmxEt+1RcD9vj2FAcSbP9TLaOpnuygU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SFra3TV6ytMeAHEULq2NK2rGNGgvzIrmZsNsb1WwghAzG7B0aS5SIUwGrb5rhVN9e
	 sw1ljr+9BhibIB/by9ToxUdEFiB2YvBNS4MczWZGFTf06jeF3g/Ay84cftz13g5xWM
	 l0VJRyT4y7xJNGh2YcnDOZUPoH7C7VCLWpgjAc2g=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261210063410epcas5p227d9f90aed9904a90ed58fd155b6d7f5~v0OMdgsDi0784007840epcas5p2r;
	Thu, 10 Dec 2026 06:34:10 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.94]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jlNG91r0Mz6B9mR; Thu, 10 Dec
	2026 06:34:09 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261210063309epcas5p2c116af441d821cfb3e49b0918b435169~v0NUPq1z01013210132epcas5p2b;
	Thu, 10 Dec 2026 06:33:09 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063306epsmtip1287d4a64b0d3010b7d50530d81b632fe~v0NRb1-Aw2262822628epsmtip1o;
	Thu, 10 Dec 2026 06:33:06 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v5 08/14] clk: samsung: exynos8855: add block peris clock
 support
Date: Thu, 10 Dec 2026 12:20:17 +0530
Message-Id: <20261210065023.3056582-9-raghav.s@samsung.com>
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
X-CMS-MailID: 20261210063309epcas5p2c116af441d821cfb3e49b0918b435169
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261210063309epcas5p2c116af441d821cfb3e49b0918b435169
References: <20261210065023.3056582-1-raghav.s@samsung.com>
	<CGME20261210063309epcas5p2c116af441d821cfb3e49b0918b435169@epcas5p2.samsung.com>

Register compatible and cmu_info data to support clocks.
CMU_PERIS, this provides clocks for PERIS

Co-developed-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 drivers/clk/samsung/clk-exynos8855.c | 178 +++++++++++++++++++++++++++
 1 file changed, 178 insertions(+)

diff --git a/drivers/clk/samsung/clk-exynos8855.c b/drivers/clk/samsung/clk-exynos8855.c
index 708c7705bec9..a264cd6ddaa8 100644
--- a/drivers/clk/samsung/clk-exynos8855.c
+++ b/drivers/clk/samsung/clk-exynos8855.c
@@ -17,8 +17,10 @@
 
 /* NOTE: Must be equal to the last clock ID increased by one */
 #define CLKS_NR_PERIC	(CLK_GOUT_PERIC_USI05_I2C_IPCLK + 1)
+#define CLKS_NR_PERIS	(CLK_GOUT_PERIS_TMU_PCLK + 1)
 #define CLKS_NR_TOP	(CLK_GOUT_CLKCMU_G3D_HTU + 1)
 
+#define EXYNOS8855_PERIS_GATE_DBG_OFFSET	0x2004
 #define EXYNOS8855_PERIC_GATE_DBG_OFFSET	0x2024
 #define EXYNOS8855_TOP_GATE_DBG_OFFSET		0x20A0
 
@@ -2019,6 +2021,179 @@ static const struct samsung_cmu_info peric_cmu_info __initconst = {
 	.memclk_offset          = EXYNOS8855_MEMCLK_OFFSET,
 };
 
+/* ---- CMU_PERIS --------------------------------------------------------- */
+
+/* Register Offset definitions for CMU_PERIS (0x10030000) */
+#define PLL_CON0_MUX_CLKCMU_PERIS_NOC_USER	0x0600
+#define PLL_CON1_MUX_CLKCMU_PERIS_NOC_USER	0x0604
+#define PLL_CON0_MUX_CLK_PERIS_GIC_USER	0x0610
+#define PLL_CON1_MUX_CLK_PERIS_GIC_USER	0x0614
+#define CMU_PERIS_CONTROLLER_OPTION0_CMU_CTRL                  0x800
+#define CLKOUT_CON_CMU_PERIS_CLKOUT0	0x0810
+#define CLK_CON_MUX_CLK_PERIS_GIC	0x1000
+#define CLK_CON_DIV_CLK_PERIS_NOCP	0x1800
+#define CLK_CON_DIV_CLK_PERIS_OTP	0x1804
+#define CLK_CON_GAT_BLK_PERIS_UID_GIC_IPCLKPORT_GICCLK	0x2004
+#define CLK_CON_GAT_BLK_PERIS_UID_CMU_PERIS_IPCLKPORT_PCLK	0x201c
+#define CLK_CON_GAT_BLK_PERIS_UID_D_TZPC_PERIS_IPCLKPORT_PCLK	0x2020
+#define CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_SUB_IPCLKPORT_PCLK	0x2024
+#define CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_TOP_IPCLKPORT_PCLK	0x2028
+#define CLK_CON_GAT_BLK_PERIS_UID_PWM_IPCLKPORT_I_PCLK_S0	0x202c
+#define CLK_CON_GAT_BLK_PERIS_UID_SPC_PERIS_IPCLKPORT_PCLK	0x203c
+#define CLK_CON_GAT_BLK_PERIS_UID_SYSREG_PERIS_IPCLKPORT_PCLK	0x2040
+#define CLK_CON_GAT_BLK_PERIS_UID_TMU_IPCLKPORT_PCLK	0x2044
+#define CLK_CON_GAT_BLK_PERIS_UID_WDT0_IPCLKPORT_PCLK	0x2048
+#define CLK_CON_GAT_BLK_PERIS_UID_WDT1_IPCLKPORT_PCLK	0x204c
+#define CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_SUB_IPCLKPORT_I_OSCCLK	0x2050
+#define CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_TOP_IPCLKPORT_I_OSCCLK	0x2054
+#define DMYQCH_CON_DFTMUX_PERIS_QCH	0x3000
+#define QCH_CON_GIC_QCH			0x3004
+#define QCH_CON_CMU_PERIS_QCH		0x3020
+#define QCH_CON_D_TZPC_PERIS_QCH	0x3024
+#define QCH_CON_PWM_QCH			0x3028
+#define QCH_CON_SPC_PERIS_QCH		0x3034
+#define QCH_CON_SYSREG_PERIS_QCH	0x3038
+#define QCH_CON_TMU_QCH			0x303c
+#define QCH_CON_WDT0_QCH		0x3040
+#define QCH_CON_WDT1_QCH		0x3044
+#define QCH_CON_OTP_CON_SUB_QCH		0x3048
+#define QCH_CON_OTP_CON_TOP_QCH		0x304c
+
+static const unsigned long peris_clk_regs[] __initconst = {
+	PLL_CON0_MUX_CLKCMU_PERIS_NOC_USER,
+	PLL_CON1_MUX_CLKCMU_PERIS_NOC_USER,
+	PLL_CON0_MUX_CLK_PERIS_GIC_USER,
+	PLL_CON1_MUX_CLK_PERIS_GIC_USER,
+	CMU_PERIS_CONTROLLER_OPTION0_CMU_CTRL,
+	CLKOUT_CON_CMU_PERIS_CLKOUT0,
+	CLK_CON_MUX_CLK_PERIS_GIC,
+	CLK_CON_DIV_CLK_PERIS_NOCP,
+	CLK_CON_DIV_CLK_PERIS_OTP,
+	CLK_CON_GAT_BLK_PERIS_UID_GIC_IPCLKPORT_GICCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_CMU_PERIS_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_D_TZPC_PERIS_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_SUB_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_TOP_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_PWM_IPCLKPORT_I_PCLK_S0,
+	CLK_CON_GAT_BLK_PERIS_UID_SPC_PERIS_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_SYSREG_PERIS_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_TMU_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_WDT0_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_WDT1_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_SUB_IPCLKPORT_I_OSCCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_TOP_IPCLKPORT_I_OSCCLK,
+	DMYQCH_CON_DFTMUX_PERIS_QCH,
+	QCH_CON_GIC_QCH,
+	QCH_CON_CMU_PERIS_QCH,
+	QCH_CON_D_TZPC_PERIS_QCH,
+	QCH_CON_PWM_QCH,
+	QCH_CON_SPC_PERIS_QCH,
+	QCH_CON_SYSREG_PERIS_QCH,
+	QCH_CON_TMU_QCH,
+	QCH_CON_WDT0_QCH,
+	QCH_CON_WDT1_QCH,
+	QCH_CON_OTP_CON_SUB_QCH,
+	QCH_CON_OTP_CON_TOP_QCH,
+};
+
+/* List of parent clocks for Muxes in CMU_PERIS */
+PNAME(mout_clkcmu_peris_noc_user_p) = { "oscclk", "dout_clkcmu_peris_noc" };
+PNAME(mout_clk_peris_gic_p) = { "oscclk", "mout_clkcmu_peris_gic_user" };
+PNAME(mout_clkcmu_peris_gic_user_p) = { "oscclk", "dout_clkcmu_peris_gic" };
+
+static const struct samsung_mux_clock peris_mux_clks[] __initconst = {
+	MUX(CLK_MOUT_PERIS_NOC_USER, "mout_clkcmu_peris_noc_user",
+	    mout_clkcmu_peris_noc_user_p, PLL_CON0_MUX_CLKCMU_PERIS_NOC_USER, 4, 1),
+	MUX(CLK_MOUT_PERIS_GIC, "mout_clk_peris_gic",
+	    mout_clk_peris_gic_p, CLK_CON_MUX_CLK_PERIS_GIC, 0, 1),
+	MUX(CLK_MOUT_PERIS_GIC_USER, "mout_clkcmu_peris_gic_user",
+	    mout_clkcmu_peris_gic_user_p, PLL_CON0_MUX_CLK_PERIS_GIC_USER, 4, 1),
+};
+
+static const struct samsung_div_clock peris_div_clks[] __initconst = {
+	DIV(CLK_DOUT_PERIS_NOCP, "dout_clkcmu_peris_nocp",
+	    "mout_clkcmu_peris_noc_user", CLK_CON_DIV_CLK_PERIS_NOCP,
+	    0, 4),
+	DIV(CLK_DOUT_PERIS_OTP, "dout_clkcmu_peris_otp",
+	    "oscclk", CLK_CON_DIV_CLK_PERIS_OTP,
+	    0, 4),
+};
+
+static const struct samsung_gate_clock peris_gate_clks[] __initconst = {
+	GATE(CLK_GOUT_PERIS_CMU_PERIS_PCLK, "gout_peris_cmu_peris_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_CMU_PERIS_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_SYSREG_PERIS_PCLK, "gout_peris_sysreg_peris_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_SYSREG_PERIS_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_WDT0_PERIS_PCLK, "gout_peris_wdt0_peris_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_WDT0_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_WDT1_PERIS_PCLK, "gout_peris_wdt1_peris_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_WDT1_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_GIC_GICCLK, "gout_peris_gic_gicclk",
+	     "mout_clk_peris_gic",
+	     CLK_CON_GAT_BLK_PERIS_UID_GIC_IPCLKPORT_GICCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_D_TZPC_PERIS_PCLK,
+	     "gout_peris_d_tzpc_peris_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_D_TZPC_PERIS_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_OTP_CON_SUB_PCLK,
+	     "gout_peris_otp_con_sub_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_SUB_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_OTP_CON_TOP_PCLK,
+	     "gout_peris_otp_con_top_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_TOP_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_PWM_I_PCLK_S0,
+	     "gout_peris_pwm_i_pclk_s0",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_PWM_IPCLKPORT_I_PCLK_S0,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_SPC_PERIS_PCLK,
+	     "gout_peris_spc_peris_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_SPC_PERIS_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_TMU_PCLK, "gout_peris_tmu_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_TMU_IPCLKPORT_PCLK,
+	     21, 0, 0),
+};
+
+static const unsigned long dcrg_sysreg[] __initconst = {
+	EXYNOS8855_DRCG_EN_OFFSET,
+};
+
+static const struct samsung_cmu_info peris_cmu_info __initconst = {
+	.mux_clks               = peris_mux_clks,
+	.nr_mux_clks            = ARRAY_SIZE(peris_mux_clks),
+	.div_clks               = peris_div_clks,
+	.nr_div_clks            = ARRAY_SIZE(peris_div_clks),
+	.gate_clks              = peris_gate_clks,
+	.nr_gate_clks           = ARRAY_SIZE(peris_gate_clks),
+	.nr_clk_ids             = CLKS_NR_PERIS,
+	.clk_regs               = peris_clk_regs,
+	.nr_clk_regs            = ARRAY_SIZE(peris_clk_regs),
+	.sysreg_clk_regs	= dcrg_sysreg,
+	.nr_sysreg_clk_regs	= ARRAY_SIZE(dcrg_sysreg),
+	.clk_name               = "bus",
+	.auto_clock_gate        = true,
+	.gate_dbg_offset        = EXYNOS8855_PERIS_GATE_DBG_OFFSET,
+	.option_offset          = CMU_PERIS_CONTROLLER_OPTION0_CMU_CTRL,
+	.drcg_offset            = EXYNOS8855_DRCG_EN_OFFSET,
+};
+
 static int __init exynos8855_cmu_probe(struct platform_device *pdev)
 {
 	const struct samsung_cmu_info *info;
@@ -2034,6 +2209,9 @@ static const struct of_device_id exynos8855_cmu_of_match[] = {
 	{
 		.compatible = "samsung,exynos8855-cmu-peric",
 		.data = &peric_cmu_info
+	}, {
+		.compatible = "samsung,exynos8855-cmu-peris",
+		.data = &peris_cmu_info,
 	}, {
 	},
 };
-- 
2.34.1

