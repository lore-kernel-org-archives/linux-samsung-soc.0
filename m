Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813310;
	b=oM+LzF97bmwqjpY5yDIb70kTH3wc5TfDvD3i514PY4OLbXFHjqPJL+JWTGkWzTJTkIpt
	 D6oZG6xcaoKOAjFjccATPEuATrF29RF+akAGbNsWcJsDGh8W2XqUzX3HOHMsjMhuxUwpv
	 0zcQWNuwy6unXfcCSVc4ewkQQOi6PXm8PyGRdW6IRjYsyIC1U/TMcVehhtd6+m6wx6+FF
	 IOHQhKmj1xCPQz1MqCpGUNFjYWOwoRL8pHsfRCHMSkxocGoOjRDsbjIlmqdqU5fzeX8Sk
	 4R10o2elwGC1TU+yisBmJqLxo2kVWLG+hkzMt0DY+lgRWNu03M4SouMjSQil2BnpCDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813310;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/B39n7jhWfeJTgqQkEobXH1/VefZ8YFe2JbBNuszeUY=;
	b=vpF64zqydWsHT0k6LV2dsBcgoxIOvTSWIzn2tiy45/+W61XBfK54ubEE0r1R8gLoBD0B
	 slkj0xaQFnIZ0phhuWkjg8eKvqodDcg4x8mHydvzxSQtYyRZFPFwVlUxcndYhNfUkcn37
	 TD7Lf5yKx9jCImNa707EoZsSfQwb9XWEJ90x46NhnvHRtbB+gNIo8Izq4y8WzJPloIy8U
	 KAxILUOGyxeR6tWWKZvSIBE4CuJcQc1UAKI/P0lFgIA83+ddeWTc9mFnN/mJT+cMwdySm
	 5BO+4lLBN2BKW8nH2P5XqpUZcpeaHVI21tC8O4oIbBOXVOUEzUE1RkcjXodw6MF/+5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPDdil5R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EFCA60A260E;
	Mon, 21 Dec 2026 00:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPDdil5R
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813310;
	b=fw01FXy6m+3V8SUEqPavxlU20XY2//NVKxBW9XSXfN4mVbQNMWrHhZiLilNir9pSOhAi
	 2BxHKm/ksUh26ZFhQ0zG/W+HLEoI7KEt6GuNMRaNxcwLiJoJO8sZxqj80fnBveP/e+Jzf
	 yUmCVgbnW1JHS1ZnylediCyz3BG2jQ1ZPZb/aUX5TX5GEWrSOFjlWB5B0yL+rvHT92YLn
	 Szahb90ZyzBFvLmbipCUTzpwRs09LXcv/wonVhSUQ7jDrNmJZLhhPvpvcBH2dN8QYzLIr
	 2zjD6zJx0gpqqM8YZ3QJekWjlhBPN/tso1EHAhtkq/IfwP14iPN6Dme1nI605uwvN2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813310;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/B39n7jhWfeJTgqQkEobXH1/VefZ8YFe2JbBNuszeUY=;
	b=TbeOj8Lun5DkQ7yQy2unXV7pxD3j1pRnuLkxFWrjwVib1A7LrXG/WSQUUCVSQkNR/oQG
	 o5USH5ItsKXtTU1Z8ZKJAIhQDm0IHxZuqcjON7Xw0oSKewlqLCPB1c3HeMXQFi0v61uaF
	 kNExpeV7FVyUTBl8Pxt+HUPqSmCon5RX52wA3dgUTOH/k9urpThAVCYnKRjDe+TbFjsic
	 u8Res2C/2qjmCil6d6HKQkP4CbVtJEL3nfiRJTKWg5/lGBvduVxqNWiCdNVrUgZhafWIA
	 u1EaFQG/GyHKy89jVAL3F53akmIIXpgbhslkoplEjYPNWAKObXwe9nYydbmj4ymS7JA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A44301F0283B;
	Mon, 21 Dec 2026 00:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813310;
	bh=/B39n7jhWfeJTgqQkEobXH1/VefZ8YFe2JbBNuszeUY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZPDdil5RZ2vSjn5z4Ob/eeqP9qcM0N2RFeDhbnnHlz2LiArhi1DmTH8ZdFKi0nvu+
	 jB73mglSJq1dEBNnMx65FnNWdI9iFYfOO3N2gg5Xp6fDuwVGip2hGIu7PHPCa7PcxY
	 mcUxbJCprONQZrZM0RhEdVXjyW6XGWFCVMEX3Gj1lEh0051ZzG2PYoEI0J5hkaUk2N
	 /3e5Fn4HRanLdB0rL1dECsqUScZ1e8HQOYBiP/liFHQmwz+QP9ypzgK2nJ8S57SusU
	 130xthL1+Jnv1AP4rJfsv4mdFzIs3U7TKB49cho3ixCTXiVtddehLX427jPSgc6+S5
	 5deG5nw9qZymg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7A6C155E7C;
	Mon, 21 Dec 2026 00:35:07 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 00:35:09 +0000
Subject: [PATCH v3 4/4] clk: samsung: exynos7: Add the FSYS0 HSIC and USB
 host clocks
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
Message-Id: <20261221-clk-exynos7-fsys0-hsic-v3-4-6e9545fa24b4@gmail.com>
References: <20261221-clk-exynos7-fsys0-hsic-v3-0-6e9545fa24b4@gmail.com>
In-Reply-To: <20261221-clk-exynos7-fsys0-hsic-v3-0-6e9545fa24b4@gmail.com>
To: krzk@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 cw00.choi@samsung.com, robh@kernel.org, s.nawrocki@samsung.com, 
 sboyd@kernel.org, conor+dt@kernel.org, peter.griffin@linaro.org
Cc: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813305; l=7841;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=7rf5Q5QvX8LXrZ7F/xi3L9qjoMNHqphlM/xoggDl7ow=;
 b=Xf4Z3xQFF24vKn3aguczvJqofsSUZTe/Nnd/j/SMp0odxYCxoAksfEc+fyFEeMXxFmq3spZ+X
 6RcvtR4GnPyD/3ciI7tkPPphRmX5FJvsER+jwlDg8aPCJz/twE8BAVL
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Model the HSIC PLL, 48 MHz divider, host bridges and PHY clocks in
CMU_FSYS0. A 24 MHz oscillator feeds the PLL and a divide-by-two path
provides the 12 MHz PHY reference. Save both PLL control words
and restore the configuration before the enable bit in CON0.

Follow the Samsung universal7420 clock driver for the AHB and AXI bridge
gates (bits 21 and 15) and the FREECLK and PHYCLOCK muxes and gates
(bits 20 and 16). Allow rate requests to select the PLL and the two 60
MHz PHY sources without exposing internal muxes to consumers.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 81 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 79 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index fe0fa5b..f43a04a 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -872,9 +872,13 @@ CLK_OF_DECLARE(exynos7_clk_peris, "samsung,exynos7-clock-peris",
 	exynos7_clk_peris_init);
 
 /* Register Offset definitions for CMU_FSYS0 (0x10E90000) */
+#define HSIC_PLL_LOCK			0x0000
+#define HSIC_PLL_CON0			0x0100
+#define HSIC_PLL_CON1			0x0104
 #define MUX_SEL_FSYS00			0x0200
 #define MUX_SEL_FSYS01			0x0204
 #define MUX_SEL_FSYS02			0x0208
+#define DIV_FSYS0			0x0600
 #define ENABLE_ACLK_FSYS00		0x0800
 #define ENABLE_ACLK_FSYS01		0x0804
 #define ENABLE_SCLK_FSYS01		0x0A04
@@ -892,17 +896,42 @@ PNAME(mout_phyclk_usbdrd300_udrd30_phyclk_user_p)	= { "fin_pll",
 				"phyclk_usbdrd300_udrd30_phyclock" };
 PNAME(mout_phyclk_usbdrd300_udrd30_pipe_pclk_user_p)	= { "fin_pll",
 				"phyclk_usbdrd300_udrd30_pipe_pclk" };
+PNAME(mout_hsic_pll_p)			= { "fin_pll", "fout_hsic_pll" };
+PNAME(mout_phyclk_usbhost20_freeclk_hsic1_user_p)	= { "fin_pll",
+				"phyclk_usbhost20_freeclk_hsic1" };
+PNAME(mout_phyclk_usbhost20_phyclock_hsic1_user_p)	= { "fin_pll",
+				"phyclk_usbhost20_phyclock_hsic1" };
+
+static const struct samsung_pll_rate_table hsic_pll_rates[] __initconst = {
+	PLL_35XX_RATE(24 * MHZ, 480000000, 240, 6, 1),
+	{ },
+};
+
+static const struct samsung_pll_clock fsys0_pll_clks[] __initconst = {
+	PLL(pll_1452x, FOUT_HSIC_PLL, "fout_hsic_pll", "fin_pll",
+	    HSIC_PLL_LOCK, HSIC_PLL_CON0, hsic_pll_rates),
+};
 
 /* fixed rate clocks used in the FSYS0 block */
 static const struct samsung_fixed_rate_clock fixed_rate_clks_fsys0[] __initconst = {
 	FRATE(0, "phyclk_usbdrd300_udrd30_phyclock", NULL, 0, 60000000),
 	FRATE(0, "phyclk_usbdrd300_udrd30_pipe_pclk", NULL, 0, 125000000),
+	FRATE(0, "phyclk_usbhost20_freeclk_hsic1", NULL, 0, 60000000),
+	FRATE(0, "phyclk_usbhost20_phyclock_hsic1", NULL, 0, 60000000),
+};
+
+static const struct samsung_fixed_factor_clock fsys0_fixed_factor_clks[] __initconst = {
+	FFACTOR(0, "oscclk_phy_div2", "fin_pll", 1, 2, 0),
 };
 
 static const unsigned long fsys0_clk_regs[] __initconst = {
+	HSIC_PLL_LOCK,
+	HSIC_PLL_CON1,
+	HSIC_PLL_CON0,
 	MUX_SEL_FSYS00,
 	MUX_SEL_FSYS01,
 	MUX_SEL_FSYS02,
+	DIV_FSYS0,
 	ENABLE_ACLK_FSYS00,
 	ENABLE_ACLK_FSYS01,
 	ENABLE_SCLK_FSYS01,
@@ -913,12 +942,21 @@ static const unsigned long fsys0_clk_regs[] __initconst = {
 static const struct samsung_mux_clock fsys0_mux_clks[] __initconst = {
 	MUX(0, "mout_aclk_fsys0_200_user", mout_aclk_fsys0_200_user_p,
 		MUX_SEL_FSYS00, 24, 1),
+	/* Rate requests must be able to switch away from the oscillator. */
+	nMUX_F(0, "mout_hsic_pll", mout_hsic_pll_p,
+	       MUX_SEL_FSYS00, 28, 1, CLK_SET_RATE_PARENT, 0),
 
 	MUX(0, "mout_sclk_mmc2_user", mout_sclk_mmc2_user_p,
 		MUX_SEL_FSYS01, 24, 1),
 	MUX(0, "mout_sclk_usbdrd300_user", mout_sclk_usbdrd300_user_p,
 		MUX_SEL_FSYS01, 28, 1),
 
+	nMUX(0, "mout_phyclk_usbhost20_freeclk_hsic1_user",
+	     mout_phyclk_usbhost20_freeclk_hsic1_user_p,
+	     MUX_SEL_FSYS02, 20, 1),
+	nMUX(0, "mout_phyclk_usbhost20_phyclock_hsic1_user",
+	     mout_phyclk_usbhost20_phyclock_hsic1_user_p,
+	     MUX_SEL_FSYS02, 16, 1),
 	MUX(0, "mout_phyclk_usbdrd300_udrd30_pipe_pclk_user",
 		mout_phyclk_usbdrd300_udrd30_pipe_pclk_user_p,
 		MUX_SEL_FSYS02, 24, 1),
@@ -927,15 +965,30 @@ static const struct samsung_mux_clock fsys0_mux_clks[] __initconst = {
 		MUX_SEL_FSYS02, 28, 1),
 };
 
+static const struct samsung_div_clock fsys0_div_clks[] __initconst = {
+	DIV_F(0, "dout_sclk_usbhost20_48m", "mout_hsic_pll",
+	      DIV_FSYS0, 4, 4, CLK_SET_RATE_PARENT, 0),
+};
+
 static const struct samsung_gate_clock fsys0_gate_clks[] __initconst = {
 	GATE(ACLK_PDMA1, "aclk_pdma1", "mout_aclk_fsys0_200_user",
 			ENABLE_ACLK_FSYS00, 3, 0, 0),
 	GATE(ACLK_PDMA0, "aclk_pdma0", "mout_aclk_fsys0_200_user",
 			ENABLE_ACLK_FSYS00, 4, 0, 0),
+	GATE(ACLK_AHB_USBHS, "aclk_ahb_usbhs", "mout_aclk_fsys0_200_user",
+	     ENABLE_ACLK_FSYS00, 21, 0, 0),
 	GATE(ACLK_AXIUS_USBDRD30X_FSYS0X, "aclk_axius_usbdrd30x_fsys0x",
 		"mout_aclk_fsys0_200_user",
 		ENABLE_ACLK_FSYS00, 19, 0, 0),
-
+	GATE(ACLK_AHB2AXI_USBHS, "aclk_ahb2axi_usbhs",
+	     "mout_aclk_fsys0_200_user",
+	     ENABLE_ACLK_FSYS00, 20, 0, 0),
+	GATE(ACLK_AXIUS_USBHS_FSYS0X, "aclk_axius_usbhs_fsys0x",
+	     "mout_aclk_fsys0_200_user",
+	     ENABLE_ACLK_FSYS00, 15, 0, 0),
+
+	GATE(ACLK_USBHOST20, "aclk_usbhost20", "mout_aclk_fsys0_200_user",
+	     ENABLE_ACLK_FSYS01, 28, 0, 0),
 	GATE(ACLK_USBDRD300, "aclk_usbdrd300", "mout_aclk_fsys0_200_user",
 		ENABLE_ACLK_FSYS01, 29, 0, 0),
 	GATE(ACLK_MMC2, "aclk_mmc2", "mout_aclk_fsys0_200_user",
@@ -947,6 +1000,14 @@ static const struct samsung_gate_clock fsys0_gate_clks[] __initconst = {
 	GATE(SCLK_USBDRD300_REFCLK, "sclk_usbdrd300_refclk", "fin_pll",
 		ENABLE_SCLK_FSYS01, 8, 0, 0),
 
+	GATE(PHYCLK_USBHOST20_FREECLK_HSIC1_USER,
+	     "phyclk_usbhost20_freeclk_hsic1_user",
+	     "mout_phyclk_usbhost20_freeclk_hsic1_user",
+	     ENABLE_SCLK_FSYS02, 20, CLK_SET_RATE_PARENT, 0),
+	GATE(PHYCLK_USBHOST20_PHYCLOCK_HSIC1_USER,
+	     "phyclk_usbhost20_phyclock_hsic1_user",
+	     "mout_phyclk_usbhost20_phyclock_hsic1_user",
+	     ENABLE_SCLK_FSYS02, 16, CLK_SET_RATE_PARENT, 0),
 	GATE(PHYCLK_USBDRD300_UDRD30_PIPE_PCLK_USER,
 		"phyclk_usbdrd300_udrd30_pipe_pclk_user",
 		"mout_phyclk_usbdrd300_udrd30_pipe_pclk_user",
@@ -956,19 +1017,35 @@ static const struct samsung_gate_clock fsys0_gate_clks[] __initconst = {
 		"mout_phyclk_usbdrd300_udrd30_phyclk_user",
 		ENABLE_SCLK_FSYS02, 28, 0, 0),
 
+	GATE(SCLK_USBHOST20_48M, "sclk_usbhost20_48m",
+	     "dout_sclk_usbhost20_48m",
+	     ENABLE_SCLK_FSYS04, 12, CLK_SET_RATE_PARENT, 0),
+	GATE(SCLK_USBHOST20_HSIC_480M, "sclk_usbhost20_hsic_480m",
+	     "mout_hsic_pll",
+	     ENABLE_SCLK_FSYS04, 16, CLK_SET_RATE_PARENT, 0),
+	GATE(OSCCLK_PHY_CLKOUT_USB20_HSIC_PHY,
+	     "oscclk_phy_clkout_usb20_hsic_phy",
+	     "oscclk_phy_div2",
+	     ENABLE_SCLK_FSYS04, 24, 0, 0),
 	GATE(OSCCLK_PHY_CLKOUT_USB30_PHY, "oscclk_phy_clkout_usb30_phy",
 		"fin_pll",
 		ENABLE_SCLK_FSYS04, 28, 0, 0),
 };
 
 static const struct samsung_cmu_info fsys0_cmu_info __initconst = {
+	.fixed_factor_clks	= fsys0_fixed_factor_clks,
+	.nr_fixed_factor_clks	= ARRAY_SIZE(fsys0_fixed_factor_clks),
+	.pll_clks		= fsys0_pll_clks,
+	.nr_pll_clks		= ARRAY_SIZE(fsys0_pll_clks),
 	.fixed_clks		= fixed_rate_clks_fsys0,
 	.nr_fixed_clks		= ARRAY_SIZE(fixed_rate_clks_fsys0),
 	.mux_clks		= fsys0_mux_clks,
 	.nr_mux_clks		= ARRAY_SIZE(fsys0_mux_clks),
+	.div_clks		= fsys0_div_clks,
+	.nr_div_clks		= ARRAY_SIZE(fsys0_div_clks),
 	.gate_clks		= fsys0_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(fsys0_gate_clks),
-	.nr_clk_ids		= FSYS0_NR_CLK,
+	.nr_clk_ids		= OSCCLK_PHY_CLKOUT_USB20_HSIC_PHY + 1,
 	.clk_regs		= fsys0_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(fsys0_clk_regs),
 };

-- 
2.56.1


