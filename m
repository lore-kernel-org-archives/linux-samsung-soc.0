Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757541;
	b=SzaKX+YYFaa+rvGquRMZJD/OQ425RBts5fG1n+XLpJ6Ij+2yakYHRXGev1+IQoV+/kha
	 R273wPrtFYJ96Tmvrd1ZGH73hn8+r1CG9u1YQVSbNrwBGBOhhRhnHv+xjpaZJZAFLs6Tn
	 s0YznGeMyeajMBMkyDL8Y1+qb7fq/eYr/PR0IgnWY2U/sV3oyJWHhMRXzChEO1pWGqypO
	 hcaXpXMpUaiPjwVFgMskPYQtCaZJCvLw0NvLdWblAuFRUfcjqyEvJasP8DikG/kpV/znj
	 lnZF3DEoiouRT2pp+cDjXsKHnVztx/tX9ofjp6+jspzCEcfg6woJPW1drXZCnH0OeXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757541;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RhvT0N89OhGxNMgtkCn9IUSN8naGcKgaicF62kOSx+M=;
	b=JgQubyB0IWSHeN+YqKaobqNe9DtzcJ/nv/0wChQr/V5mGlBQCYu5FFky5sCQ4ZXByxFF
	 VKnXEJ53Fpq9j7zs/cYaYEkWWGPBkeKG/kKSPQ9PiLQj3shAsY78ZF6fmFf5yeQoihS7A
	 f2UDFcnKxEmboVnBBzWR53zMywPMy0YHpHQknJ8L/ZXzltdELVFdXMMrFypFYD3sgza9a
	 mmozg7DWouq/rejYWFLm9jy4S2pAhbP0iRVXslvfLlBoysoy2jTAJSJDW2GRBgGWuyteE
	 6dLT8scryAapzAepjaugPGC0q0S5aEQ6WbqDmjccVuXLbMQV0PgsT8vuOpIFoYnmsOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sxk+nfVP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C751606A6A2;
	Sun, 20 Dec 2026 09:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sxk+nfVP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757541;
	b=yOugZzbPgqSM2ZAP8ctulsqEyG0yhDAanuk89AWPStUFWvXJmauGvs8PD56JdgwcLsU4
	 8e2T2CJjnpX97a6yCOl7PtALRSRSKRFEgidjqXmrNmajXBHXb4DTTQ/8a4IJzBGoegmFU
	 /WBaLP2u8CKn2mw/wyqa2i1lmTNd+NSK9n2Nh85LK0pBCxPtcbqDZwQ0jR0N8rY7XKtU9
	 078ETRhW4svAek/FBWX/EzGOQ/ZuLEqUOHHyjOSekwfhC12aQG0covg2ylWxfpuxQc3Lz
	 5vAU0Sb1ZXfBNWU+PPeB3wjirwlQ+1HohmSSp4M15v9DjClIF7hs1O8OKhQrgXLrjEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757541;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RhvT0N89OhGxNMgtkCn9IUSN8naGcKgaicF62kOSx+M=;
	b=R4izmOc9opRjwxDS+tFrtN8seTmaVE1oRurOI1p24gT/jNJ8aT2KE5cPe3hmNaspprmY
	 QZoYSHfgnV5FgPBwuqtiaZvyGuNtniBUV7AhEyVD013ruEbUaVzjPCyVW7UNqCRMfxVYB
	 UBsx83lCtYir/ZQQqvFd6/aNlOBi2VVPzO6rVjx7xHlOuP5EH2AMNX4TLvu1j2BRgn4OA
	 V+14A6k9esAQJcWUEKZ8EwaFeKjamRN4GI+TMB/SquHED9/JhoYu8iO+PcOBBOjVDYPCW
	 hAgafaIGHAlSt67RhIAO67vBlNBMx667pvk1PGCAXryxW3GZPiE9ZsfYmBYv0xZycLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4F91A1F00AE8;
	Sun, 20 Dec 2026 09:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757541;
	bh=RhvT0N89OhGxNMgtkCn9IUSN8naGcKgaicF62kOSx+M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Sxk+nfVPTKlTMcG8ouogGk2jE7f+aFPePNNVgwSAIYPW51BOvxm8vLG09Tg7qoIYB
	 MNy53x1hXG/CnScFtanXdtrMyjJqcGsq8zL3XkU/3eJ7zalqfka9ixx8N/4k/WySd5
	 6Rv6PAvfgzA3Xe+z3Wr+QfLLGHQRz3Ek/1vDA4rPa9EiIds8H+fbKJhT/G4Sq90VXF
	 aOf1qUCgTMYLzU4pC5vXkjBqrmEbv+2uCfTha405Qo8Ci7vdjuHKu8PSyMFt7NPeld
	 +Ryi31LXmfUSDuAdzOfkBhhnh3030aUV/TZqHVCrAZfbKHGbZEKv/hKLXgJsqiAx0P
	 znS8wHOW/BtzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C815F55C14;
	Sun, 20 Dec 2026 09:05:35 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:05:37 +0000
Subject: [PATCH 4/4] phy: samsung-usb2: Add Exynos7420 HSIC support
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
Message-Id: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-4-42e5517ef001@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757533; l=13112;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=uQV1wEXxuW9UXTT7WHhOkMKEMxusZvASRwnjkFlQVc0=;
 b=SmmGrIxcyS4FAGiw9rgIR3o765Lipu1Vf6B89ndcvvwWloj1nYI0p/mYg8nG+qYb/hRQURLUo
 A0J1Sek2ITfAscpp9+nXAcP7xf6HAxsMc6hODIQ9bv10e/ORCniE4ih
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Use the shared USB2 PHY driver for the internal modem link on
Exynos7420. Request the 480 MHz HSIC clock before its 48 MHz divider and
select the two 60 MHz PHY outputs. Check the final rates on each
power-up before enabling the gates and accessing the PHY.

The power callbacks already prepare clocks and regulators in sleepable
context. Serialize register sequences with a mutex so the PHY can sleep
during settling. Update only the HSIC isolation bit in the PMU shared
with USB3. Roll back clock references on failure and restore the PHY
state if isolation fails on power-down.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/phy/samsung/Kconfig               |   2 +-
 drivers/phy/samsung/phy-exynos5250-usb2.c | 123 ++++++++++++++++++++++++++++++
 drivers/phy/samsung/phy-samsung-usb2.c    |  72 +++++++++++++++--
 drivers/phy/samsung/phy-samsung-usb2.h    |  14 +++-
 4 files changed, 202 insertions(+), 9 deletions(-)

diff --git a/drivers/phy/samsung/Kconfig b/drivers/phy/samsung/Kconfig
index b7ab402..86f1b69 100644
--- a/drivers/phy/samsung/Kconfig
+++ b/drivers/phy/samsung/Kconfig
@@ -65,7 +65,7 @@ config PHY_EXYNOS4X12_USB2
 config PHY_EXYNOS5250_USB2
 	bool
 	depends on PHY_SAMSUNG_USB2
-	default SOC_EXYNOS5250 || SOC_EXYNOS5420
+	default SOC_EXYNOS5250 || SOC_EXYNOS5420 || (ARCH_EXYNOS && ARM64)
 
 config PHY_S5PV210_USB2
 	bool "Support for S5PV210"
diff --git a/drivers/phy/samsung/phy-exynos5250-usb2.c b/drivers/phy/samsung/phy-exynos5250-usb2.c
index 21b0607..8a0d628 100644
--- a/drivers/phy/samsung/phy-exynos5250-usb2.c
+++ b/drivers/phy/samsung/phy-exynos5250-usb2.c
@@ -52,6 +52,13 @@
 
 /* HSIC0 & HSIC1 */
 #define EXYNOS_5250_HSICPHYCTRL1			0x10
+#define EXYNOS_7420_HSICPHYTUNE1			0x14
+#define EXYNOS_7420_HSICPHYTUNE1_TXSRTUNE_MASK		GENMASK(7, 4)
+#define EXYNOS_7420_HSICPHYTUNE1_TXSRTUNE_DEFAULT	(0x3 << 4)
+#define EXYNOS_7420_HSICPHYTUNE1_TXPRDTUNE_MASK		GENMASK(3, 2)
+#define EXYNOS_7420_HSICPHYTUNE1_TXPRDTUNE_DEFAULT	(0x2 << 2)
+#define EXYNOS_7420_HSICPHYTUNE1_TXRPUTUNE_MASK		GENMASK(1, 0)
+#define EXYNOS_7420_HSICPHYTUNE1_TXRPUTUNE_DEFAULT	0x2
 #define EXYNOS_5250_HSICPHYCTRL2			0x20
 
 #define EXYNOS_5250_HSICPHYCTRLX_REFCLKSEL_MASK		(0x3 << 23)
@@ -115,11 +122,18 @@
 #define EXYNOS_5250_USBOTGSYS_SIDDQ_UOTG		BIT(1)
 #define EXYNOS_5250_USBOTGSYS_FORCE_SUSPEND		BIT(0)
 
+/* Exynos7420 overcurrent control */
+#define EXYNOS_7420_HOSTOVRCURCTL			0x58
+#define EXYNOS_7420_HOSTOVRCURCTL_OVERCUR_SEL		BIT(1)
+#define EXYNOS_7420_HOSTOVRCURCTL_OVER_CURRENT		BIT(0)
+
 /* Isolation, configured in the power management unit */
 #define EXYNOS_5250_USB_ISOL_OTG_OFFSET		0x704
 #define EXYNOS_5250_USB_ISOL_HOST_OFFSET	0x708
 #define EXYNOS_5420_USB_ISOL_HOST_OFFSET	0x70C
 #define EXYNOS_5250_USB_ISOL_ENABLE		BIT(0)
+#define EXYNOS_7420_USB_ISOL_HSIC_OFFSET	0x704
+#define EXYNOS_7420_USB_ISOL_HSIC_ENABLE	BIT(1)
 
 /* Mode switch register */
 #define EXYNOS_5250_MODE_SWITCH_OFFSET		0x230
@@ -416,3 +430,112 @@ const struct samsung_usb2_phy_config exynos5420_usb2_phy_config = {
 	.phys			= exynos5420_phys,
 	.rate_to_clk		= exynos5250_rate_to_clk,
 };
+
+static int exynos7420_hsic_power_on(struct samsung_usb2_phy_instance *inst)
+{
+	struct samsung_usb2_phy_driver *drv = inst->drv;
+	u32 val;
+	int ret;
+
+	/* Bit 0 in the same register controls the USB3 PHY. */
+	ret = regmap_set_bits(drv->reg_pmu, EXYNOS_7420_USB_ISOL_HSIC_OFFSET,
+			      EXYNOS_7420_USB_ISOL_HSIC_ENABLE);
+	if (ret)
+		return ret;
+
+	fsleep(10);
+
+	/* The internal HSIC link has no external overcurrent input. */
+	val = readl(drv->reg_phy + EXYNOS_7420_HOSTOVRCURCTL);
+	val |= EXYNOS_7420_HOSTOVRCURCTL_OVERCUR_SEL |
+	       EXYNOS_7420_HOSTOVRCURCTL_OVER_CURRENT;
+	writel(val, drv->reg_phy + EXYNOS_7420_HOSTOVRCURCTL);
+
+	val = readl(drv->reg_phy + EXYNOS_5250_HOSTPHYCTRL0);
+	val &= ~EXYNOS_5250_HOSTPHYCTRL0_PHYSWRSTALL;
+	writel(val, drv->reg_phy + EXYNOS_5250_HOSTPHYCTRL0);
+
+	val = readl(drv->reg_phy + EXYNOS_5250_HSICPHYCTRL1);
+	val &= ~(EXYNOS_5250_HSICPHYCTRLX_REFCLKSEL_MASK |
+		 EXYNOS_5250_HSICPHYCTRLX_REFCLKDIV_MASK |
+		 EXYNOS_5250_HSICPHYCTRLX_SIDDQ |
+		 EXYNOS_5250_HSICPHYCTRLX_FORCESLEEP |
+		 EXYNOS_5250_HSICPHYCTRLX_FORCESUSPEND |
+		 EXYNOS_5250_HSICPHYCTRLX_PHYSWRST);
+	val |= EXYNOS_5250_HSICPHYCTRLX_REFCLKSEL_DEFAULT |
+	       EXYNOS_5250_HSICPHYCTRLX_REFCLKDIV_12;
+	writel(val, drv->reg_phy + EXYNOS_5250_HSICPHYCTRL1);
+
+	val = readl(drv->reg_phy + EXYNOS_5250_HOSTEHCICTRL);
+	val |= EXYNOS_5250_HOSTEHCICTRL_ENAINCRXALIGN |
+	       EXYNOS_5250_HOSTEHCICTRL_ENAINCR4 |
+	       EXYNOS_5250_HOSTEHCICTRL_ENAINCR8 |
+	       EXYNOS_5250_HOSTEHCICTRL_ENAINCR16;
+	writel(val, drv->reg_phy + EXYNOS_5250_HOSTEHCICTRL);
+
+	val = readl(drv->reg_phy + EXYNOS_7420_HSICPHYTUNE1);
+	val &= ~(EXYNOS_7420_HSICPHYTUNE1_TXSRTUNE_MASK |
+		 EXYNOS_7420_HSICPHYTUNE1_TXPRDTUNE_MASK |
+		 EXYNOS_7420_HSICPHYTUNE1_TXRPUTUNE_MASK);
+	val |= EXYNOS_7420_HSICPHYTUNE1_TXSRTUNE_DEFAULT |
+	       EXYNOS_7420_HSICPHYTUNE1_TXPRDTUNE_DEFAULT |
+	       EXYNOS_7420_HSICPHYTUNE1_TXRPUTUNE_DEFAULT;
+	writel(val, drv->reg_phy + EXYNOS_7420_HSICPHYTUNE1);
+
+	fsleep(50);
+
+	return 0;
+}
+
+static int exynos7420_hsic_power_off(struct samsung_usb2_phy_instance *inst)
+{
+	struct samsung_usb2_phy_driver *drv = inst->drv;
+	void __iomem *host = drv->reg_phy + EXYNOS_5250_HOSTPHYCTRL0;
+	void __iomem *hsic = drv->reg_phy + EXYNOS_5250_HSICPHYCTRL1;
+	u32 host_ctrl = readl(host);
+	u32 hsic_ctrl = readl(hsic);
+	int ret;
+
+	writel(host_ctrl | EXYNOS_5250_HOSTPHYCTRL0_PHYSWRSTALL, host);
+	writel(hsic_ctrl | EXYNOS_5250_HSICPHYCTRLX_SIDDQ |
+	       EXYNOS_5250_HSICPHYCTRLX_FORCESLEEP |
+	       EXYNOS_5250_HSICPHYCTRLX_FORCESUSPEND, hsic);
+
+	ret = regmap_clear_bits(drv->reg_pmu, EXYNOS_7420_USB_ISOL_HSIC_OFFSET,
+				EXYNOS_7420_USB_ISOL_HSIC_ENABLE);
+	if (ret) {
+		/* The PHY core retains the power reference on error. */
+		writel(hsic_ctrl, hsic);
+		writel(host_ctrl, host);
+	}
+
+	return ret;
+}
+
+/* Set the HSIC PLL rate before programming its 48 MHz divider. */
+static const struct samsung_usb2_phy_clk exynos7420_hsic_clks[] = {
+	{ "ahb" },
+	{ "ahb2axi" },
+	{ "axius" },
+	{ "hsic", 480 * MHZ },
+	{ "usbhost", 48 * MHZ },
+	{ "freeclk", 60 * MHZ },
+	{ "phyclk", 60 * MHZ },
+};
+
+static const struct samsung_usb2_common_phy exynos7420_phys[] = {
+	{
+		.label		= "hsic",
+		.id		= 0,
+		.power_on	= exynos7420_hsic_power_on,
+		.power_off	= exynos7420_hsic_power_off,
+	},
+};
+
+const struct samsung_usb2_phy_config exynos7420_usb2_phy_config = {
+	.extra_clks		= exynos7420_hsic_clks,
+	.num_extra_clks		= ARRAY_SIZE(exynos7420_hsic_clks),
+	.ref_rate		= 12 * MHZ,
+	.num_phys		= ARRAY_SIZE(exynos7420_phys),
+	.phys			= exynos7420_phys,
+};
diff --git a/drivers/phy/samsung/phy-samsung-usb2.c b/drivers/phy/samsung/phy-samsung-usb2.c
index 307d33a..6756eb1 100644
--- a/drivers/phy/samsung/phy-samsung-usb2.c
+++ b/drivers/phy/samsung/phy-samsung-usb2.c
@@ -12,9 +12,41 @@
 #include <linux/of.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
-#include <linux/spinlock.h>
+#include <linux/mutex.h>
 #include "phy-samsung-usb2.h"
 
+static int samsung_usb2_phy_enable_clks(struct samsung_usb2_phy_driver *drv)
+{
+	const struct samsung_usb2_phy_config *cfg = drv->cfg;
+	unsigned int i;
+	int ret;
+
+	if (cfg->ref_rate && clk_get_rate(drv->ref_clk) != cfg->ref_rate)
+		return -EINVAL;
+
+	for (i = 0; i < cfg->num_extra_clks; i++) {
+		unsigned long rate = cfg->extra_clks[i].rate;
+		struct clk *clk = drv->extra_clks[i].clk;
+
+		if (!rate)
+			continue;
+
+		ret = clk_set_rate(clk, rate);
+		if (ret)
+			return ret;
+	}
+
+	/* Check the final rates of all branches sharing a parent. */
+	for (i = 0; i < cfg->num_extra_clks; i++) {
+		unsigned long rate = cfg->extra_clks[i].rate;
+
+		if (rate && clk_get_rate(drv->extra_clks[i].clk) != rate)
+			return -EINVAL;
+	}
+
+	return clk_bulk_prepare_enable(cfg->num_extra_clks, drv->extra_clks);
+}
+
 static int samsung_usb2_phy_power_on(struct phy *phy)
 {
 	struct samsung_usb2_phy_instance *inst = phy_get_drvdata(phy);
@@ -36,10 +68,14 @@ static int samsung_usb2_phy_power_on(struct phy *phy)
 	ret = clk_prepare_enable(drv->ref_clk);
 	if (ret)
 		goto err_instance_clk;
+	ret = samsung_usb2_phy_enable_clks(drv);
+	if (ret)
+		goto err_extra_clks;
+
 	if (inst->cfg->power_on) {
-		spin_lock(&drv->lock);
+		mutex_lock(&drv->lock);
 		ret = inst->cfg->power_on(inst);
-		spin_unlock(&drv->lock);
+		mutex_unlock(&drv->lock);
 		if (ret)
 			goto err_power_on;
 	}
@@ -47,6 +83,8 @@ static int samsung_usb2_phy_power_on(struct phy *phy)
 	return 0;
 
 err_power_on:
+	clk_bulk_disable_unprepare(drv->cfg->num_extra_clks, drv->extra_clks);
+err_extra_clks:
 	clk_disable_unprepare(drv->ref_clk);
 err_instance_clk:
 	clk_disable_unprepare(drv->clk);
@@ -66,12 +104,13 @@ static int samsung_usb2_phy_power_off(struct phy *phy)
 	dev_dbg(drv->dev, "Request to power_off \"%s\" usb phy\n",
 		inst->cfg->label);
 	if (inst->cfg->power_off) {
-		spin_lock(&drv->lock);
+		mutex_lock(&drv->lock);
 		ret = inst->cfg->power_off(inst);
-		spin_unlock(&drv->lock);
+		mutex_unlock(&drv->lock);
 		if (ret)
 			return ret;
 	}
+	clk_bulk_disable_unprepare(drv->cfg->num_extra_clks, drv->extra_clks);
 	clk_disable_unprepare(drv->ref_clk);
 	clk_disable_unprepare(drv->clk);
 	if (drv->vbus)
@@ -121,6 +160,7 @@ static const struct of_device_id samsung_usb2_phy_of_match[] = {
 	},
 #endif
 #ifdef CONFIG_PHY_EXYNOS5250_USB2
+#ifndef CONFIG_ARM64
 	{
 		.compatible = "samsung,exynos5250-usb2-phy",
 		.data = &exynos5250_usb2_phy_config,
@@ -129,6 +169,12 @@ static const struct of_device_id samsung_usb2_phy_of_match[] = {
 		.compatible = "samsung,exynos5420-usb2-phy",
 		.data = &exynos5420_usb2_phy_config,
 	},
+#else
+	{
+		.compatible = "samsung,exynos7420-usb2-phy",
+		.data = &exynos7420_usb2_phy_config,
+	},
+#endif
 #endif
 #ifdef CONFIG_PHY_S5PV210_USB2
 	{
@@ -162,7 +208,7 @@ static int samsung_usb2_phy_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	dev_set_drvdata(dev, drv);
-	spin_lock_init(&drv->lock);
+	mutex_init(&drv->lock);
 
 	drv->cfg = cfg;
 	drv->dev = dev;
@@ -201,6 +247,20 @@ static int samsung_usb2_phy_probe(struct platform_device *pdev)
 		return PTR_ERR(drv->ref_clk);
 	}
 
+	if (cfg->num_extra_clks) {
+		drv->extra_clks = devm_kcalloc(dev, cfg->num_extra_clks,
+					       sizeof(*drv->extra_clks), GFP_KERNEL);
+		if (!drv->extra_clks)
+			return -ENOMEM;
+
+		for (i = 0; i < cfg->num_extra_clks; i++)
+			drv->extra_clks[i].id = cfg->extra_clks[i].name;
+
+		ret = devm_clk_bulk_get(dev, cfg->num_extra_clks, drv->extra_clks);
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to get PHY clocks\n");
+	}
+
 	drv->ref_rate = clk_get_rate(drv->ref_clk);
 	if (drv->cfg->rate_to_clk) {
 		ret = drv->cfg->rate_to_clk(drv->ref_rate, &drv->ref_reg_val);
diff --git a/drivers/phy/samsung/phy-samsung-usb2.h b/drivers/phy/samsung/phy-samsung-usb2.h
index ebaf43b..a1d8f19 100644
--- a/drivers/phy/samsung/phy-samsung-usb2.h
+++ b/drivers/phy/samsung/phy-samsung-usb2.h
@@ -13,7 +13,7 @@
 #include <linux/phy/phy.h>
 #include <linux/device.h>
 #include <linux/regmap.h>
-#include <linux/spinlock.h>
+#include <linux/mutex.h>
 #include <linux/regulator/consumer.h>
 
 #define KHZ 1000
@@ -35,6 +35,7 @@ struct samsung_usb2_phy_driver {
 	const struct samsung_usb2_phy_config *cfg;
 	struct clk *clk;
 	struct clk *ref_clk;
+	struct clk_bulk_data *extra_clks;
 	struct regulator *vbus;
 	unsigned long ref_rate;
 	u32 ref_reg_val;
@@ -42,7 +43,8 @@ struct samsung_usb2_phy_driver {
 	void __iomem *reg_phy;
 	struct regmap *reg_pmu;
 	struct regmap *reg_sys;
-	spinlock_t lock;
+	/* Serialize PHY register sequences shared by all instances. */
+	struct mutex lock;
 	struct samsung_usb2_phy_instance instances[];
 };
 
@@ -53,8 +55,15 @@ struct samsung_usb2_common_phy {
 	char *label;
 };
 
+struct samsung_usb2_phy_clk {
+	const char *name;
+	unsigned long rate;
+};
 
 struct samsung_usb2_phy_config {
+	const struct samsung_usb2_phy_clk *extra_clks;
+	unsigned int num_extra_clks;
+	unsigned long ref_rate;
 	const struct samsung_usb2_common_phy *phys;
 	int (*rate_to_clk)(unsigned long, u32 *);
 	unsigned int num_phys;
@@ -67,5 +76,6 @@ extern const struct samsung_usb2_phy_config exynos4210_usb2_phy_config;
 extern const struct samsung_usb2_phy_config exynos4x12_usb2_phy_config;
 extern const struct samsung_usb2_phy_config exynos5250_usb2_phy_config;
 extern const struct samsung_usb2_phy_config exynos5420_usb2_phy_config;
+extern const struct samsung_usb2_phy_config exynos7420_usb2_phy_config;
 extern const struct samsung_usb2_phy_config s5pv210_usb2_phy_config;
 #endif

-- 
2.56.1


