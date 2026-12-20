Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797778482;
	b=fZIikGMU44GZBPj0ydhgmupsKXCrG4FY9jKQrjC7pMJ+eHEbv0LYHMIXcT9+OGeH6P+2
	 xMH6ui1GQzVa/rTXUP+wacSrAP4HXL/jSbXlvr1oDpHaqu9DMW+Rm5+v2C80r6/bnnnMK
	 b8Btl2yQzKhF7Sh9O7NJqdAILzrRgvV9xjom4POhyxejCOZnswUA+maF40R+Ozbf6TKFB
	 b0AYT4sPfpFww8XbC9YkiH9/ro1sNekHsPhBl/8iMiq0o7bUaWqIOBaHqr0zOyToacDPW
	 syjpT6vuluzGRMgLFFhj43OobrA+2pnZ9qKYcLboH7KT/jtldro4bJQru+gYk2zf1Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778482;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GCrrOYYyG7YxRIsnyZ4EBUqNOUFiGv1vAv749YuBuu8=;
	b=WL1wPW345sJ49F8RwiCNqbUY+5skUcOhBIVpnT6oV1qBxvDOnUh5ldKGKh0gC61BBFXH
	 bEEurWFIjbjOMSw6ZbQ09vLO1bdyl1f7EJ6lQGJ7RRDy6mqIxnQU7tdxQN/A1gEJzBQg8
	 RBMwCHvF/ZbyGsp+PuFzm+McpxPrmjcYApDc6z4fcr76kvU5HrKeMc+73Ifg1ueJlNH7k
	 c9PkY5hu+zYejX9+jPnZ2nzPKYqZ7ZbnMDYsBnaukoKAMxs7F1QbOuVuMUN76/2HbdORJ
	 SrLxKSmS0K6qGWrQQZtF2QQES9DPzc7BQ1ZvlUwdxNnzXoFxtuSE0owC8DLueH8WaHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amqXSFZC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0D6606A691;
	Sun, 20 Dec 2026 14:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amqXSFZC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778482;
	b=eC7O4yKIcBtluFPcpehPVhyDxOtGIzEdm+QkiPumdtzk2MlZ+akIa6hYJNkseaOXCLyi
	 Tb9HjISI+E4QNPi8OlBpTUYe3HV+F23b/tE/YPgxodsWmMHyXGsq9HnXLES+RVblbghde
	 Lov6aFVBx5ylunCsPXVaTI4CmBVuIvsqo5WSzrAuPrHY2k3hLQMdIoX1l4RfrxJV+aGeJ
	 iQt8X6S1WvHFMBpW9OdpzK4dsm/1bf89HTa0sEQiB41BtPawfKAaiP8FhnmyPjtbjRDTP
	 Ttdy4HhyVCIbcJr9dBaw/8QZqEb/4tAtBHL8QTPZSxH8M1HV9xzOhic69M8Y5odKd7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778482;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GCrrOYYyG7YxRIsnyZ4EBUqNOUFiGv1vAv749YuBuu8=;
	b=VPaLlB7HZ7f01SyZ0VQ066YXdyjZ9O/z8+iMCEmv8CaVapjk2qXnInD5UutR0hR+we3S
	 TQ8bzIBJO14pxhsAIbTxrD3YRqZocdtXnxIRr6XHgIQiArWPYHe3FryZ48K/MTF0C1z7r
	 14rwYxn7J2lN6JsBb9GZzp9C8aWrUZyHvG1MmzBrV5NofAlgSbALUfm7mTWR0nwbNDz3W
	 AMqgxUSx38cjUsnt88rYJmY03JwWYc6Br/RST7Mkhr7gPV7ryBx2pB2RtBXT1tJP0hu7t
	 tnGgI+IJnQe3w72ci97aTrTxtJQcmmUttRUK+IpN6oQ5AByektKrggPBgu5KYeOoiqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4AE681F008B4;
	Sun, 20 Dec 2026 14:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778482;
	bh=GCrrOYYyG7YxRIsnyZ4EBUqNOUFiGv1vAv749YuBuu8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=amqXSFZCn+GmNGEKhjPReTp+F+gNySFYKuRSMMnuGNf6HJI5wMA5RTQdHA9y8vv61
	 85a4WMM/zUyiTOPuBPr8MF+I+VIl87WbT/ktG5kxI6vRFcYTn9IOiOQ5Fti3y6W7ZI
	 aYt6zn2ozALUsrtQtdPXmgeKw2Vr9roCbw4HCiPEmoPpIWQt/u3AvBZvcCPs/cGwAv
	 /LOvJKPpUOo0qLDJl0waREsvYH7eei4Ppsbmj1QrG5AyLOwhwlgUOYjrFR/KXbb917
	 huuNsUnscRFUELgMwOsYf6FjJbuY69k3+7In/RmQV8bWmwF1evOAbdhOhY1JODn2WZ
	 ro5ePU/CVWY6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CF9D055D20;
	Sun, 20 Dec 2026 14:54:40 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 14:54:40 +0000
Subject: [PATCH v2 2/4] clk: samsung: exynos7: Add the FSYS0 HSIC and USB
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
Message-Id: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-2-54976033741d@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com>
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com>
To: jbrunet+clk@baylibre.com, robh@kernel.org, peter.griffin@linaro.org, 
 bmasney+clk@redhat.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
 vkoul@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org, 
 cw00.choi@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-clk@vger.kernel.org, m.szyprowski@samsung.com, 
 devicetree@vger.kernel.org, alim.akhtar@samsung.com, mani@kernel.org, 
 neil.armstrong@linaro.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778479; l=8388;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=6egOft9V9im4sDyJ5cV1szWaX+A8owkE/Ev+cAI/2KE=;
 b=HIZg2JMOkkFMS7sAdqgJcmlA7ijsKJqGY6cdlN/Q/W7lj6I9/39s6XRxtc4q2mXx3t1iF0IkR
 BxfjCgxyf2yDy5a+NywyPlHLwZLusDPiBR97FoGp1Xb+MVKex5pdTeS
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
provides the 12 MHz PHY reference. Return zero for an unprogrammed PLL
with a zero predivider when CCF reads the initial rate.

Follow the Samsung universal7420 clock driver for the AHB and AXI bridge
gates (bits 21 and 15) and the FREECLK and PHYCLOCK muxes and gates
(bits 20 and 16). Allow rate requests to select the PLL and the two 60
MHz PHY sources without exposing internal muxes to consumers.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 79 ++++++++++++++++++++++++++++++++++++++-
 drivers/clk/samsung/clk-pll.c     |  4 ++
 2 files changed, 81 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index fe0fa5b..fdc8c73 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -872,9 +872,12 @@ CLK_OF_DECLARE(exynos7_clk_peris, "samsung,exynos7-clock-peris",
 	exynos7_clk_peris_init);
 
 /* Register Offset definitions for CMU_FSYS0 (0x10E90000) */
+#define HSIC_PLL_LOCK			0x0000
+#define HSIC_PLL_CON0			0x0100
 #define MUX_SEL_FSYS00			0x0200
 #define MUX_SEL_FSYS01			0x0204
 #define MUX_SEL_FSYS02			0x0208
+#define DIV_FSYS0			0x0600
 #define ENABLE_ACLK_FSYS00		0x0800
 #define ENABLE_ACLK_FSYS01		0x0804
 #define ENABLE_SCLK_FSYS01		0x0A04
@@ -892,17 +895,41 @@ PNAME(mout_phyclk_usbdrd300_udrd30_phyclk_user_p)	= { "fin_pll",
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
+	HSIC_PLL_CON0,
 	MUX_SEL_FSYS00,
 	MUX_SEL_FSYS01,
 	MUX_SEL_FSYS02,
+	DIV_FSYS0,
 	ENABLE_ACLK_FSYS00,
 	ENABLE_ACLK_FSYS01,
 	ENABLE_SCLK_FSYS01,
@@ -913,12 +940,21 @@ static const unsigned long fsys0_clk_regs[] __initconst = {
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
@@ -927,15 +963,30 @@ static const struct samsung_mux_clock fsys0_mux_clks[] __initconst = {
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
@@ -947,6 +998,14 @@ static const struct samsung_gate_clock fsys0_gate_clks[] __initconst = {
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
@@ -956,19 +1015,35 @@ static const struct samsung_gate_clock fsys0_gate_clks[] __initconst = {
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
diff --git a/drivers/clk/samsung/clk-pll.c b/drivers/clk/samsung/clk-pll.c
index 3d837bd..075bad2 100644
--- a/drivers/clk/samsung/clk-pll.c
+++ b/drivers/clk/samsung/clk-pll.c
@@ -221,6 +221,10 @@ static unsigned long samsung_pll35xx_recalc_rate(struct clk_hw *hw,
 	pdiv = (pll_con >> PLL35XX_PDIV_SHIFT) & PLL35XX_PDIV_MASK;
 	sdiv = (pll_con >> PLL35XX_SDIV_SHIFT) & PLL35XX_SDIV_MASK;
 
+	/* A powered-down HSIC PLL may not have been programmed yet. */
+	if (!pdiv)
+		return 0;
+
 	fvco *= mdiv;
 	do_div(fvco, (pdiv << sdiv));
 

-- 
2.56.1


