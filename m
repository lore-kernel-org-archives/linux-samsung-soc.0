Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797778483;
	b=cMeaHTBDgRjhvl2vYcgw6ZseADS8J83avIngh2Cq0KkO5B6+5P4HpsRyjqeAUGBw/3HV
	 RE/MY2gkkLy9Wtp86Ozvc86L3Vo2H0LWxxGpB0zQsZPxE05YgA30+6u5dm3n+0oc8iiWA
	 LTP9K1oKryoVsctt8gEdrxJqES6ChFw9aKPF6nPQOTao0QLBcWiIA3t9d6yVIZkTOgfCX
	 HiOJteofbwZ8NV0tEX7DNuwJkIXKmWEpqbmuzycOSeLlR9g+McILjP0ZT/EK0nxMx3PJr
	 4mYW/GjKApOt46ud8i8UYScT4QIrzsbx4Re2r4gYTQufh0StdlOraYhYmfuNVP3LPBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778483;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EIAAA0VQsygmiorXtjR2txSrYJjhcq6h6rHWYkGndBc=;
	b=jovQ11yx2leOl8+XcYgx9KeFBwUmx94MCtj4QpMVDkJlpsEFZXTd/yKRB80tJMX9hwVI
	 LIn3FiBx2hrDnmh2uc0X230+fnFps4dGZYDy+fYQy0GJRlY5H475VEfa5GlpE7A4uzm4K
	 IRH7GGEtmx+gAgO+Z38do3ffhniuCAH2l3O6NlslnGH5a9R41M8cVfPwERkRvGyv2iPfV
	 WgvDQClxdN334XJh/k9v+MvAE686II0EQ67Nlq97gutvrc7NMneSskj2KcUKkKVY/j1fQ
	 7icDmG0o64AX7xPvN2EbktjL/IaDGatSG9JL1rzgjCvGVwa6BMkTXzSskAjdADLaDGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZSLKHGa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 861EC60A380F;
	Sun, 20 Dec 2026 14:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZSLKHGa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778483;
	b=LFjWQolW41k9yHcJHzS6hIWDqVBb/fS9d3f/Nbt9vUrrkWw6GyW8Sb9MpVkRElYDibpj
	 u7K9losf0MtcLDpkG3V2Yylv+emuq45B6H83SG5J9AQdixs7o9UdsiIi6cVrIVRQFuZeg
	 k0Iur1frLsz/vz7UL1Yrfka/8gtb1RdMu5S5i8PyG1/+WHfMPsGQlRINTpvwXaItLfWiR
	 JLkwhxN3fDjmpYf3ASJ6tc5CHx34xBz6NwT1x5zhQIHEQX8fV/5FhbFdimH/Ux/AcR2PU
	 l4ao8O7O+AuTuvEgG9Teg71+7duJ6+JX/2PPVaDc1dkMAYls32da7GNxR3fu6PPvcNQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778483;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EIAAA0VQsygmiorXtjR2txSrYJjhcq6h6rHWYkGndBc=;
	b=zrjYXVjcjWBgCf6KzeuMaH1BaI2NfIHkWO4I1BgG4Mo4LUmaR//BGWdyhkW2jjVXf0VC
	 0F8hwl325a+g+y+HLm06FwA4y+GMHwcZNea9P56ODs0w5+Axm/eLqGK5l7gHpk8tBT1a7
	 REqgomyaDhYA2MRsyJvi7R1sjLaR6vV0F/sWH2sNeWZquBymjBk5492lxWDeV/HG3YB8F
	 dCd+KsevMBygvnKoUz8oTJil+/yBV7b7ZiIbRspFcTxSmxzK1HNWkbZc4VFVPtOWjX5Rz
	 +dm4dAneBjma7B3lC/PbsgvB/jAaLaEugQD9l+y5gnkS/fjHcSDndX4BZzJOd7WQSWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C4C8C1F00AC4;
	Sun, 20 Dec 2026 14:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778483;
	bh=EIAAA0VQsygmiorXtjR2txSrYJjhcq6h6rHWYkGndBc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OZSLKHGad1Xvo0SerqDqy2gO2TLURq4Ae01uXusgQ/iI0CzJkeL8vTxINxk4/CNzA
	 LZrv4aPyXm4l5tVMEk3RPOYd43QQ7rpAQuhzzzT/H8/ym+UG1iT043bAfCAKgfTX3b
	 2G8mOSmp0Kr2bQ6XhEn5CLl7F8fsLphk9MpK91za63TPeV5Gp3kjDAtmTjSlsUxVBJ
	 dNMiGSC/ceCxcZ+p6TkGsQHlFld0viDu072M//tU2JmHVp6MVwyIkqFY/nKgAu+cIG
	 G7ZIGKc/U7W9kJ3DYxxG/2luz4luK+jyZfe3Ol32XkCJ9e8rcGlpeUjemS92jVPRNW
	 dGyBbF8BijHWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4FEA355D28;
	Sun, 20 Dec 2026 14:54:41 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 14:54:42 +0000
Subject: [PATCH v2 4/4] phy: samsung-usb2: Add Exynos7420 HSIC support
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
Message-Id: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-4-54976033741d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778479; l=14471;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=aqjALkIgrzEcaQMxWZOrt+opFpK5XAaYjPvH9yLGeF8=;
 b=YYRKxLetSHpRxeBpazZ/Hi8uQYpUiirblXR7KVp1FiEsPMkKsRccWBrteBrjP0uID7xKKkXYe
 PNcYdCAICZ3Bv7sqfzfQheRc6dJ6Ul0iVYKTnwHMkE/rI8rMmS9rrxX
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

Use the Exynos7420 sequence in Samsung universal7420
drivers/usb/phy/phy-samsung-usb2-cal.c. It releases host reset before
programming HSIC and does not pulse the individual PHY reset as the
Exynos5250 sequence does. Keep the two implementations in separate
objects selected by the SoC configuration.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/phy/samsung/Kconfig               |   5 +
 drivers/phy/samsung/Makefile              |   1 +
 drivers/phy/samsung/phy-exynos7420-usb2.c | 156 ++++++++++++++++++++++++++++++
 drivers/phy/samsung/phy-samsung-usb2.c    |  71 ++++++++++++--
 drivers/phy/samsung/phy-samsung-usb2.h    |  14 ++-
 5 files changed, 239 insertions(+), 8 deletions(-)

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
index 0000000..00ebc5f
--- /dev/null
+++ b/drivers/phy/samsung/phy-exynos7420-usb2.c
@@ -0,0 +1,156 @@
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
+	.extra_clks		= exynos7420_hsic_clks,
+	.num_extra_clks		= ARRAY_SIZE(exynos7420_hsic_clks),
+	.ref_rate		= 12 * MHZ,
+	.num_phys		= ARRAY_SIZE(exynos7420_phys),
+	.phys			= exynos7420_phys,
+};
diff --git a/drivers/phy/samsung/phy-samsung-usb2.c b/drivers/phy/samsung/phy-samsung-usb2.c
index 307d33a..602b78a 100644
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


