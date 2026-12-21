Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813314;
	b=mEbycuyvGTzRrWz4czUpRdUqvHd0C0medU4ys2GZMZBfg3sGFx1sXhLhw/0vT575YvVD
	 N2hXEtVVGmSlPisEhS06DXiF3WEH9fz86PpfP5px/7Q54YEbEGJ6Q3zlirzZOamiqqyNn
	 Bl2PDwfamaC/LUWrcFOAD39piFp5MsbvdcXSUvcPoadhf+pMBFmseYzCpyzGPHenRX7VP
	 I5MV998kF2u/LNb5riETiktBqnneP16N3GDd53B3jnX65fHzpTceDOVFxwsvRfX7MtMsT
	 Y4rIhG3M1pkLOysiqS0fa8pcNocNONLBYq94+Ctp5fTZ36kJtmM0dr1fLxisSCoAzIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813314;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1DEmFM+BXUaYHVidT4UEIwc8hfUIlTo8QEUd5JExZno=;
	b=PaN1NuI001PJWLQDU3zce/jFNmq4EHBZvI5sKAUX0qFxUzRLMlOIPulNjllcJAAIw+hD
	 eL+MqPgK1tZm1N5YV209+809s0QNJQLDuUdYc6ACaNS7zjLfiqkRdIOTPvGQAQgC25fD+
	 blgkbq5uSAaiPWpOFmqAnFy/eV+/u+7O5E4TkEq5Qhl3EZSKH/vRAV6w3ERloWHq39+/R
	 bcM4jSbUzTKQQflChRLD/+7iskCh1/NhJY3lNwZBGqpSrbKfhhPmm/5yURVCK8K8rBzwb
	 x49vEBBeqqWbexGG2TIczS0weL75DvsnoThP4tA60+rbK7cjzE4naa1AIGWJLEtQVOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5pFJ8gA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B26606A6BC;
	Mon, 21 Dec 2026 00:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5pFJ8gA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813314;
	b=LhJyNg6ehIIWjFGAwjZ8s5Q40cNFg0dj3HelDS8/npyKFtuU9kbV2r3jLIbleQjqc0jk
	 5Sf/DNfFO7S+CGVJdzTwcOQr+3C0IKtaDHK/MGiS8iJ3YLhE+60ZxC78ti661EaC82qSc
	 6P4Q97KQ4+O8geJvZm7mAYGOtKEAFSeStcYjC2EMmJczDLT2hE6JQQ5o29jF1Kak47iz8
	 TwfOm+JfSj1Heb9WI8EVR5LDMOlGisRHUzZSgEANyvENmagtAoRIEu920vYkgPveLtJbi
	 GzE8HJDFXFC1H2zsSsJXgsIXGsQJd0s15kroy1jFBJj05+SucT5BG9N07Y7/4AXQ6rQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813314;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1DEmFM+BXUaYHVidT4UEIwc8hfUIlTo8QEUd5JExZno=;
	b=gIvz4xNurp4WQkir9tNOQIpKUh1Mqjd6Owzt+anNC5lAmD8mWuSLrbXwSXwuy6/3pkvG
	 rmAKpl0iDooxVIAF6H84GY1n6qcCgrZ1snFDrKXkMxiSYrxbcNcrT3+D4DpLT2QJ+UxM4
	 NeHGwUyuKaoTNXd4lVLw/ZdtwJTwMn6NzlFxxxf2Ra/K5nY8P4Ena7zUfYpcssqr2gwnF
	 Izk8xVQVoSVMVK/rZjZ52qx17vG+8Q5BXiSWDtsotvKhnAR7J/EhHsgcrbibut2YecBRm
	 aiU/qXa1Xuc7U3q4OhxmBGcStbyUdl643XlZusESAYKTF8MOOdtEAB5yhUb/DiwfwAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 27B971F00AF4;
	Mon, 21 Dec 2026 00:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813314;
	bh=1DEmFM+BXUaYHVidT4UEIwc8hfUIlTo8QEUd5JExZno=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=V5pFJ8gA7GaCg3iyEUVGvi54kgTIKA6NbxeIZkPjU3fzkkqk58l/2Uzh1xrHf+Tav
	 R4430KAZeG934kAFkq6ZnlX76WrIy6QU5MMO2eDxowhip0n6cziQcg2ON3pQ9SCCdN
	 S9YzZgbgIKObiDJe3Box77mzphBIRFrtp8bTbKpvsBTh/3PL+H976hyhZGB+SPxsb6
	 HQy7+ooARxMKB/khEDuZsWLymZ1joPDEYd1j5hf67x3mpB4HxIfWyxZhAL6jE4c8JG
	 59sFdoJqmcBfmlV6yT2udmgHh815b8ZroWsjQ0B5o3rFTYGF7PzzT8ENeEIkZZLKAa
	 t62FacSQ1eFRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ABD7C55E7C;
	Mon, 21 Dec 2026 00:35:12 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 00:35:12 +0000
Subject: [PATCH v3 2/2] phy: samsung-usb2: Add Exynos7420 HSIC support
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
Message-Id: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-2-e13d378aa7ba@gmail.com>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
In-Reply-To: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
To: robh@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
 conor+dt@kernel.org, krzk+dt@kernel.org, vkoul@kernel.org
Cc: devicetree@vger.kernel.org, neil.armstrong@linaro.org, 
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
 m.szyprowski@samsung.com, linux-kernel@vger.kernel.org, 
 alim.akhtar@samsung.com, mani@kernel.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813310; l=15259;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=k9m9QjhrDlEVb81HGPMJOA1HoGefkuqZs5vGudOr/ew=;
 b=yy7iF9zJcmLLk3uu3MhhfrMg/08rpLuzTW3jVuZtzs+08VPbvUzD0N0TcamyRR1U/cBLsODY/
 xxU8Vy/oFf4AhNKpZshDvokF9NAOwkjgjx+MVuaaj5TN2IC0QGZ+2Ks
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
state in power-up order if isolation fails on power-down. Allow the
same settling time before returning the error. Skip VBUS handling
for the internal HSIC link.

Use the Exynos7420 sequence in Samsung universal7420
drivers/usb/phy/phy-samsung-usb2-cal.c. It releases host reset before
programming HSIC and does not pulse the individual PHY reset as the
Exynos5250 sequence does. Keep the two implementations in separate
objects selected by the SoC configuration.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/phy/samsung/Kconfig               |   5 +
 drivers/phy/samsung/Makefile              |   1 +
 drivers/phy/samsung/phy-exynos7420-usb2.c | 158 ++++++++++++++++++++++++++++++
 drivers/phy/samsung/phy-samsung-usb2.c    |  85 +++++++++++++---
 drivers/phy/samsung/phy-samsung-usb2.h    |  15 ++-
 5 files changed, 250 insertions(+), 14 deletions(-)

diff --git a/drivers/phy/samsung/Kconfig b/drivers/phy/samsung/Kconfig
index b7ab402..f08f3f7 100644
--- a/drivers/phy/samsung/Kconfig
+++ b/drivers/phy/samsung/Kconfig
@@ -67,6 +67,11 @@ config PHY_EXYNOS5250_USB2
 	depends on PHY_SAMSUNG_USB2
 	default SOC_EXYNOS5250 || SOC_EXYNOS5420
 
+config PHY_EXYNOS7420_USB2
+	bool
+	depends on PHY_SAMSUNG_USB2
+	default ARCH_EXYNOS && ARM64
+
 config PHY_S5PV210_USB2
 	bool "Support for S5PV210"
 	depends on PHY_SAMSUNG_USB2
diff --git a/drivers/phy/samsung/Makefile b/drivers/phy/samsung/Makefile
index 3426826..0e7ce94 100644
--- a/drivers/phy/samsung/Makefile
+++ b/drivers/phy/samsung/Makefile
@@ -14,6 +14,7 @@ phy-exynos-usb2-y			+= phy-samsung-usb2.o
 phy-exynos-usb2-$(CONFIG_PHY_EXYNOS4210_USB2)	+= phy-exynos4210-usb2.o
 phy-exynos-usb2-$(CONFIG_PHY_EXYNOS4X12_USB2)	+= phy-exynos4x12-usb2.o
 phy-exynos-usb2-$(CONFIG_PHY_EXYNOS5250_USB2)	+= phy-exynos5250-usb2.o
+phy-exynos-usb2-$(CONFIG_PHY_EXYNOS7420_USB2)	+= phy-exynos7420-usb2.o
 phy-exynos-usb2-$(CONFIG_PHY_S5PV210_USB2)	+= phy-s5pv210-usb2.o
 obj-$(CONFIG_PHY_EXYNOS5_USBDRD)	+= phy-exynos5-usbdrd.o
 obj-$(CONFIG_PHY_EXYNOS5250_SATA)	+= phy-exynos5250-sata.o
diff --git a/drivers/phy/samsung/phy-exynos7420-usb2.c b/drivers/phy/samsung/phy-exynos7420-usb2.c
new file mode 100644
index 0000000..e6e027a
--- /dev/null
+++ b/drivers/phy/samsung/phy-exynos7420-usb2.c
@@ -0,0 +1,158 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Samsung Exynos7420 HSIC PHY
+ *
+ * Register definitions based on phy-exynos5250-usb2.c.
+ * Copyright (C) 2013 Samsung Electronics Co., Ltd.
+ */
+
+#include <linux/bits.h>
+#include <linux/delay.h>
+#include <linux/io.h>
+#include <linux/regmap.h>
+
+#include "phy-samsung-usb2.h"
+
+#define EXYNOS_7420_HOSTPHYCTRL0			0x0
+#define EXYNOS_7420_HOSTPHYCTRL0_PHYSWRSTALL		BIT(31)
+#define EXYNOS_7420_HSICPHYCTRL1			0x10
+#define EXYNOS_7420_HSICPHYTUNE1			0x14
+#define EXYNOS_7420_HSICPHYTUNE1_TXSRTUNE_MASK		GENMASK(7, 4)
+#define EXYNOS_7420_HSICPHYTUNE1_TXSRTUNE_DEFAULT	(0x3 << 4)
+#define EXYNOS_7420_HSICPHYTUNE1_TXPRDTUNE_MASK		GENMASK(3, 2)
+#define EXYNOS_7420_HSICPHYTUNE1_TXPRDTUNE_DEFAULT	(0x2 << 2)
+#define EXYNOS_7420_HSICPHYTUNE1_TXRPUTUNE_MASK		GENMASK(1, 0)
+#define EXYNOS_7420_HSICPHYTUNE1_TXRPUTUNE_DEFAULT	0x2
+#define EXYNOS_7420_HSICPHYCTRL1_REFCLKSEL_MASK		(0x3 << 23)
+#define EXYNOS_7420_HSICPHYCTRL1_REFCLKSEL_DEFAULT	(0x2 << 23)
+#define EXYNOS_7420_HSICPHYCTRL1_REFCLKDIV_MASK		(0x7f << 16)
+#define EXYNOS_7420_HSICPHYCTRL1_REFCLKDIV_12		(0x24 << 16)
+#define EXYNOS_7420_HSICPHYCTRL1_SIDDQ			BIT(6)
+#define EXYNOS_7420_HSICPHYCTRL1_FORCESLEEP		BIT(5)
+#define EXYNOS_7420_HSICPHYCTRL1_FORCESUSPEND		BIT(4)
+#define EXYNOS_7420_HSICPHYCTRL1_PHYSWRST		BIT(0)
+#define EXYNOS_7420_HOSTEHCICTRL			0x30
+#define EXYNOS_7420_HOSTEHCICTRL_ENAINCRXALIGN		BIT(29)
+#define EXYNOS_7420_HOSTEHCICTRL_ENAINCR4		BIT(28)
+#define EXYNOS_7420_HOSTEHCICTRL_ENAINCR8		BIT(27)
+#define EXYNOS_7420_HOSTEHCICTRL_ENAINCR16		BIT(26)
+#define EXYNOS_7420_HOSTOVRCURCTL			0x58
+#define EXYNOS_7420_HOSTOVRCURCTL_OVERCUR_SEL		BIT(1)
+#define EXYNOS_7420_HOSTOVRCURCTL_OVER_CURRENT		BIT(0)
+#define EXYNOS_7420_USB_ISOL_HSIC_OFFSET	0x704
+#define EXYNOS_7420_USB_ISOL_HSIC_ENABLE	BIT(1)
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
+	/*
+	 * Follow the Exynos7420 CAL sequence. Release the host reset
+	 * before configuring HSIC without a separate PHY reset pulse.
+	 */
+	val = readl(drv->reg_phy + EXYNOS_7420_HOSTPHYCTRL0);
+	val &= ~EXYNOS_7420_HOSTPHYCTRL0_PHYSWRSTALL;
+	writel(val, drv->reg_phy + EXYNOS_7420_HOSTPHYCTRL0);
+
+	val = readl(drv->reg_phy + EXYNOS_7420_HSICPHYCTRL1);
+	val &= ~(EXYNOS_7420_HSICPHYCTRL1_REFCLKSEL_MASK |
+		 EXYNOS_7420_HSICPHYCTRL1_REFCLKDIV_MASK |
+		 EXYNOS_7420_HSICPHYCTRL1_SIDDQ |
+		 EXYNOS_7420_HSICPHYCTRL1_FORCESLEEP |
+		 EXYNOS_7420_HSICPHYCTRL1_FORCESUSPEND |
+		 EXYNOS_7420_HSICPHYCTRL1_PHYSWRST);
+	val |= EXYNOS_7420_HSICPHYCTRL1_REFCLKSEL_DEFAULT |
+	       EXYNOS_7420_HSICPHYCTRL1_REFCLKDIV_12;
+	writel(val, drv->reg_phy + EXYNOS_7420_HSICPHYCTRL1);
+
+	val = readl(drv->reg_phy + EXYNOS_7420_HOSTEHCICTRL);
+	val |= EXYNOS_7420_HOSTEHCICTRL_ENAINCRXALIGN |
+	       EXYNOS_7420_HOSTEHCICTRL_ENAINCR4 |
+	       EXYNOS_7420_HOSTEHCICTRL_ENAINCR8 |
+	       EXYNOS_7420_HOSTEHCICTRL_ENAINCR16;
+	writel(val, drv->reg_phy + EXYNOS_7420_HOSTEHCICTRL);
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
+	void __iomem *host = drv->reg_phy + EXYNOS_7420_HOSTPHYCTRL0;
+	void __iomem *hsic = drv->reg_phy + EXYNOS_7420_HSICPHYCTRL1;
+	u32 host_ctrl = readl(host);
+	u32 hsic_ctrl = readl(hsic);
+	int ret;
+
+	writel(host_ctrl | EXYNOS_7420_HOSTPHYCTRL0_PHYSWRSTALL, host);
+	writel(hsic_ctrl | EXYNOS_7420_HSICPHYCTRL1_SIDDQ |
+	       EXYNOS_7420_HSICPHYCTRL1_FORCESLEEP |
+	       EXYNOS_7420_HSICPHYCTRL1_FORCESUSPEND, hsic);
+
+	ret = regmap_clear_bits(drv->reg_pmu, EXYNOS_7420_USB_ISOL_HSIC_OFFSET,
+				EXYNOS_7420_USB_ISOL_HSIC_ENABLE);
+	if (ret) {
+		/* The PHY core retains the power reference on error. */
+		writel(host_ctrl, host);
+		writel(hsic_ctrl, hsic);
+		fsleep(50);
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
+	{ "free", 60 * MHZ },
+	{ "hsic_phy", 60 * MHZ },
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
+	.no_vbus		= true,
+	.extra_clks		= exynos7420_hsic_clks,
+	.num_extra_clks		= ARRAY_SIZE(exynos7420_hsic_clks),
+	.ref_rate		= 12 * MHZ,
+	.num_phys		= ARRAY_SIZE(exynos7420_phys),
+	.phys			= exynos7420_phys,
+};
diff --git a/drivers/phy/samsung/phy-samsung-usb2.c b/drivers/phy/samsung/phy-samsung-usb2.c
index 307d33a..36f7db6 100644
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
@@ -130,6 +169,12 @@ static const struct of_device_id samsung_usb2_phy_of_match[] = {
 		.data = &exynos5420_usb2_phy_config,
 	},
 #endif
+#ifdef CONFIG_PHY_EXYNOS7420_USB2
+	{
+		.compatible = "samsung,exynos7420-usb2-phy",
+		.data = &exynos7420_usb2_phy_config,
+	},
+#endif
 #ifdef CONFIG_PHY_S5PV210_USB2
 	{
 		.compatible = "samsung,s5pv210-usb2-phy",
@@ -162,7 +207,7 @@ static int samsung_usb2_phy_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	dev_set_drvdata(dev, drv);
-	spin_lock_init(&drv->lock);
+	mutex_init(&drv->lock);
 
 	drv->cfg = cfg;
 	drv->dev = dev;
@@ -201,6 +246,20 @@ static int samsung_usb2_phy_probe(struct platform_device *pdev)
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
@@ -208,12 +267,14 @@ static int samsung_usb2_phy_probe(struct platform_device *pdev)
 			return ret;
 	}
 
-	drv->vbus = devm_regulator_get(dev, "vbus");
-	if (IS_ERR(drv->vbus)) {
-		ret = PTR_ERR(drv->vbus);
-		if (ret == -EPROBE_DEFER)
-			return ret;
-		drv->vbus = NULL;
+	if (!cfg->no_vbus) {
+		drv->vbus = devm_regulator_get(dev, "vbus");
+		if (IS_ERR(drv->vbus)) {
+			ret = PTR_ERR(drv->vbus);
+			if (ret == -EPROBE_DEFER)
+				return ret;
+			drv->vbus = NULL;
+		}
 	}
 
 	for (i = 0; i < drv->cfg->num_phys; i++) {
diff --git a/drivers/phy/samsung/phy-samsung-usb2.h b/drivers/phy/samsung/phy-samsung-usb2.h
index ebaf43b..7fb5613 100644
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
 
@@ -53,11 +55,19 @@ struct samsung_usb2_common_phy {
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
+	bool no_vbus;
 	bool has_mode_switch;
 	bool has_refclk_sel;
 };
@@ -67,5 +77,6 @@ extern const struct samsung_usb2_phy_config exynos4210_usb2_phy_config;
 extern const struct samsung_usb2_phy_config exynos4x12_usb2_phy_config;
 extern const struct samsung_usb2_phy_config exynos5250_usb2_phy_config;
 extern const struct samsung_usb2_phy_config exynos5420_usb2_phy_config;
+extern const struct samsung_usb2_phy_config exynos7420_usb2_phy_config;
 extern const struct samsung_usb2_phy_config s5pv210_usb2_phy_config;
 #endif

-- 
2.56.1


