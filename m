Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757540;
	b=wxDCSBSSlkKwQlZIU8nQVVJ6shy19Rf+XL0pPyETZMxmngRMuG86RfL/CXggcgeNJSt3
	 pjmFtkgfoOLfq+vNCc3K/s4KZ7LrUik11qPeWhcMtzg1172amxIvXAPOKRJ30ar258TSs
	 89FwgQXjNe3nnO/FZctmdwjUqzktt5yPhwiM+r8N3M1QmvRAP/s8a5W8eeL8h7CZG7Jfk
	 /zPFkD8/WE8//UFAad0wodXorjkMh2EWTA29BgPNaq0dR3NrVMTqv6kGe+b9Nf+82g+IJ
	 S9fm0SrC6e47ELacrPTeY/G99NaK0+5VWRwYdvbYAgNEw8i5rON94GHM6k/AoD1fYug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757540;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wJEiIETVO/j7WkwimK5FQbsfNclOXhHofOblRoocUys=;
	b=MGFRVQcEDMTUfpmpToH8NvrvEOPVHsyaysVZ1pDhu6gG3I2TuKrHKgwABWEyCHZvLUPU
	 EpLHSItF46g04h/FW0VQnqC8kdipnSNdUNy88Iua5CT1X8n7E5Q634Xbpt2IPZdRQG9h7
	 RpRyErM1sG6Fv+2rd45Oi3n/Ntnx1fkePIt1kstOUhVDvF0pO6tg9JSK8tCU5yiU8zOHc
	 yGafCjCb1LWHfV0g72tiABMPQvdwjvoK6cAHSUKbp5st0TvMdrJXfoL4ka1gke25Ba3sc
	 8Uov1QW8VkXRRq/rd9tFEXLVeY7yUZDuKgrDwCNKnejrd4cn4unaTfMjCVCReLiHLLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EopKsiES;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025AE606A325;
	Sun, 20 Dec 2026 09:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EopKsiES
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757539;
	b=FqW+xm47Z0uJtGrOC3WYsA7AF//GUNkkJSczEjN0QtzGMf617dLfWVX3yNB0wI4xyYrD
	 eBKZ+fWO3uG/p23/6HcUboilduabIrbriTrN4jXuYtvbUy/gqaHjtfgBU9ZaO8x28YWRf
	 mSZvkiFpaj9KhDVjUh59SosZwuu0B1cNHpSJgwMPS2HGo77GqI/GIOwhMVylefZxjHnRd
	 VgVeQTD2uaC/Vc/byMOGAzfRGwHGzNdruEexUaa2f9iukEC0ZZ1BBfaB0IjhFgcgpU/0F
	 4wwinMT+5y7Gi3STrVG8hw+BD0jOAWRxrCAGjNFsD1+rmOgkLIeYLb15326xGndsM8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757539;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wJEiIETVO/j7WkwimK5FQbsfNclOXhHofOblRoocUys=;
	b=CwQplbKVC4nVz+wtdeDcCB2ElFF2q1xfRDJxj74jI8UleWWe5Y5FWCwJ2Pm1ntmVRcW7
	 K4B69e28K0IH21j+U6zGTaVbv6jMEuLI9AbZ95vcSVIpiMp8kyx/fhAVSFSzc+pzXKnJi
	 4D7vJRELEL9MPAiqQ6Jr3bcWkG39NEsU4c4J/TuerBgpmUrLYSRmN2NCq0WV8+mPKJdsX
	 MNkzL2+Dv9zlsQq2NlKdqAN73lC7TPwCOSNiwQ0LdKH5wOdMGkqkXjs+SNIXKzQkBgSAQ
	 fonn8xF6kF7K9qLZebozCjMc0pTR/lomL7TcgzPvnkcUTpiTv2YF8M9aCJGUkjmYG8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C038D1F00AE7;
	Sun, 20 Dec 2026 09:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757539;
	bh=wJEiIETVO/j7WkwimK5FQbsfNclOXhHofOblRoocUys=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EopKsiESo550IsU3YIFdba3OTnk6WOsqJfmyRdwaaZE/luaT3++lcidQV0Y009Cpx
	 w7Rvps0K5DE5PgYQcJ8yQ95bGMA40wo+zL5TcTMqEXDgDNnj4zVmj0Gt6Xxk2dLeNu
	 va6u6Wi7A02Oblgz6MdzJHKrc2OKGeH7SCBlUPvqZkP+w/PtBUFqxTJCR3bKfiwpDs
	 9qxgVCo5SZQnO6aZX2ziusTNcdp0PwwUOe7T3te1LkqCYdjo+l6k0u7o9239JA5N1r
	 RwICSzh+DLbhfj6kgMVzLb8Hd5w38QPMusV4igB27uqmOaNIDfXlptn7N8PiDKP974
	 Ywuhg8Sd0q+Ug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C94355C0C;
	Sun, 20 Dec 2026 09:05:35 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:05:35 +0000
Subject: [PATCH 2/4] clk: samsung: exynos7: Add the FSYS0 HSIC and USB host
 clocks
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
Message-Id: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-2-42e5517ef001@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com>
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com>
To: robh@kernel.org, jbrunet+clk@baylibre.com, krzk+dt@kernel.org, 
 vkoul@kernel.org, sboyd@kernel.org, s.nawrocki@samsung.com, 
 cw00.choi@samsung.com, conor+dt@kernel.org, bmasney+clk@redhat.com, 
 peter.griffin@linaro.org
Cc: neil.armstrong@linaro.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, m.szyprowski@samsung.com, 
 alim.akhtar@samsung.com, linux-clk@vger.kernel.org, mani@kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757533; l=8247;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=AnRhMoypIFiq23LDZEgfnzqfoU8Z2s9CcW28VotHE7s=;
 b=oE/bYeUTsyDFB3eUYhni/elsaz7RKE/Mj2iHP1opnSsbC3As55B1ZuS/ZsXKeXF6GFaCSozNL
 o+oFBFdl12AC2jmWyc9uH6Z5gQvGoVpyrRgqlVuvbq1dLgJ2wBdv6eQ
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
 drivers/clk/samsung/clk-exynos7.c | 77 ++++++++++++++++++++++++++++++++++++++-
 drivers/clk/samsung/clk-pll.c     |  4 ++
 2 files changed, 80 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index fe0fa5b..75b9271 100644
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
@@ -956,16 +1015,32 @@ static const struct samsung_gate_clock fsys0_gate_clks[] __initconst = {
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
 	.nr_clk_ids		= FSYS0_NR_CLK,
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


