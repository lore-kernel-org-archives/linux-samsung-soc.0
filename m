Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661292;
	b=1GjKadLBXRQiBrnuHpytdEiQn7XlLrWIYBHjSKAOU7Z0A1vK7uMV/snE1Jp3rPC7SOko
	 /Vox8B0KtluX9yqdiYSodXW93MF//TZJ3dfYFSR7a69ESUfpufMNVvN6zHjV4ERlmBGCv
	 HWsJTmXyGtYvmkANL6c2fUEyGX9JCgQALZErKsMdPOV4BZ4SvbHvJ48p6pQyWUt6iCRqf
	 qbtpgcONIRKhKJh5Wf781f9OfFUgktVqkX4lxDyp0Xy1kDUgFcyVg+SpG4HcZrMe8ohZe
	 7DdpHLzIhPsnqdLo0kHLDc2wlRZlf5xoX6G4O2yVSQpnCate0Vm7+SQ9l0U0kEiqieQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=iaiyvFEtmuOua2ppg1yC2Ygba/CXbrX9UzhNSjTKblI=;
	b=JYJtWCvTHZJnnLla+wDA/t4ycDPeFFBuG9c4j5vwJK0AAsyyYneVaAicXCgD14Uy9VU1
	 JkSR6gYLXNV35kMVdnm0OUKA+J9JxPIbi0Xn96sF6cLiHxXM0P6OrKnlt7/N9Gv+L458k
	 /qTfX9Do2UDjN3TBu6SqSW/25lgVbYj7lJ5fx+TGLoQdl5KWuucr0nNARRINUhWAvM+A9
	 sFk1qcU0cuLBLCVVafBdgkn9MNu0qTa8DCcfW79Qi+l+lMTZOQDWtBNc81JoyB2nYxPAP
	 2X3MeNvsWqsSykhVaZxFKoMwndjPHbrultziccu/GGS0qKo49yuNvDQfBo+ITKY9RoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Hv5eJk6I;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6219060A2605
	for <linux-samsung-soc@vger.kernel.org>; Sat, 19 Dec 2026 06:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6219060A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Hv5eJk6I
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53522770cso21328155ad.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 22:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661292; x=1798266092; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iaiyvFEtmuOua2ppg1yC2Ygba/CXbrX9UzhNSjTKblI=;
        b=Hv5eJk6IZFyvSJoXqwpcAW6HfrSJzFEiPU/bvLLPkU9/0ALZ48f+v4zPmBllTAG6be
         C6TXrjQll7ut7WC7+JSukl3wYBZ9O+9XpN/0dgR/6Ux5kRWE3gPRxGfeWU4kGdk4rptb
         mzrwf5emW8vSGht5RwC2cL1AgpzXAsJw3kUiBStTbNKp9eOt2zlP2I0diKXe0pL60UwD
         MLE5mqulan9ppFmGm9+aanOxYAMO46+ByE+Lx+Hm4IdwTfhHYS2QUhbGJX+TdIKv7iu6
         7zojOMIrujAxDUtsA5yaIYWeddQam8Ygq/Z64WdNUiWs044eIJ2Ht8urG+zPzqMEjG7B
         eD8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661292; x=1798266092;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iaiyvFEtmuOua2ppg1yC2Ygba/CXbrX9UzhNSjTKblI=;
        b=HAYvYiO/QGoVJpZbH93ZVSUsT21XoA4wo2WTnVmZhx7lGhe4LvqZcwhv6dktsx4D/l
         486Nt4CXdGs0B45l+1uxFbWha9MBgmwM63q3VeR2F5pdH2b3B7mWRnP1QvRuk+MYM/HT
         CBk+37qZxSZzReJDOGi500xxbhmRzYYAt2usN0H2DCQ7PSJmc/0s8t74Ujoo4Q2aPMLC
         RH5Hd4XXjwGhChQhlYsrFwgLKQr6333mSo/VzTopQ7hChv+P8u0Kb7DgoNnWqTdTvGjI
         ZVZzaQi8vb293boZ7wPEUkoHwRBpBJcEKbehIRgTivRykPUohZKPl8jbjExa23bar8tH
         PWfw==
X-Forwarded-Encrypted: i=1; AL+hErFqoUMlRLXBK1OqUFIlXmOZi7T0tAdYXLehsHbiqKyKRccjsXsFml44mxHCwQdJHTUw5JXChQubJzwIH8+GTtLauw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFroayO2MYz44HlcnFLaLNDUNnsvxg6PeD2trBmhud/+DD8zx6s
	4xJzx1Jqa4rZSdsErbaqxXp6rlGIZGkz0y3P6HwMPld7oxr1A9NUYArQtiaTURdo6aaOrFgD7HU
	KeNWu9K0IK59zYfDD1g==
X-Received: from plxm11.prod.google.com ([2002:a17:902:db0b:b0:2f5:3bb2:19f3])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:ce10:b0:2f5:837c:f95d with SMTP id d9443c01a7336-2f58cca1a79mr7186235ad.13.1797661291472;
 Fri, 18 Dec 2026 22:21:31 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:22 +0000
In-Reply-To: <20261219062115.3928958-9-rdbabiera@google.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261219062115.3928958-9-rdbabiera@google.com>
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=9722; i=rdbabiera@google.com;
 h=from:subject; bh=ZrDTmTOOYjJCmSUsUiTji7p5iNS3rJLAk+4AYrwVG7Y=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlOLOXrvcUtQsOveAwATLf+ud4rS8c1MZ5Nd01/84L
 TRD5nl4RykLgxgXg6yYIgt3ySXpU+F7HTisihfAzGFlAhnCwMUpABPxNWNkeN3GWr8uqqE/0blT
 o+Hta7aXJ5/JaG1o/bbNffvSu4vuMzIy/H8ds1nbK/drZYVoqFZEWpS61vUbHo4switVr8Q8M2P iBQA=
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-15-rdbabiera@google.com>
Subject: [PATCH 6/7] phy: google: Add USB3 API for the STAR 6887553 DWC3 soft
 reset workaround
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
Content-Type: text/plain; charset="UTF-8"

On DWC_usb31 2.10a and earlier, a controller soft reset can break the
controller's handshake with the ComboPHY Type-C Assist (TCA) block,
causing TCA mode switches to fail (Synopsys STAR 6887553).

Map the already-defined "usb3_core" register region and export three
workaround helpers for the DWC3 glue:

- google_usb3_phy_mplla_force_off(): force the MPLLA off via its enable
  override and poll until it turns off.
- google_usb3_phy_mplla_override_release(): release the override and
  hand the MPLLA back to the PHY.
- google_usb3_phy_set_ss_rxdet_disable_override(): enable or disable
  overriding ss_rxdet_disable to 0 to mask the TCA request.

Enable the ss_rxdet_disable override during USB3 PHY init as well so it
stays masked until the glue releases it after a reset. The helpers may
be called from atomic context (under xhci->lock), so they do not sleep
or take phy_mutex.

Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 MAINTAINERS                        |   1 +
 drivers/phy/phy-google-usb.c       | 146 +++++++++++++++++++++++++++++
 include/linux/phy/phy-google-usb.h |  38 ++++++++
 3 files changed, 185 insertions(+)
 create mode 100644 include/linux/phy/phy-google-usb.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 3839407e89f7..7d559f6a290c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11434,6 +11434,7 @@ F:	drivers/soc/samsung/gs101-pmu.c
 F:	drivers/phy/samsung/phy-gs101-ufs.c
 F:	drivers/usb/dwc3/dwc3-google.c
 F:	include/dt-bindings/clock/google,gs101*
+F:	include/linux/phy/phy-google-usb.h
 K:	[gG]oogle.?[tT]ensor
 
 GPD FAN DRIVER
diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 2acdb2b0e534..d441c4c4a985 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -8,6 +8,7 @@
 #include <linux/bitfield.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/kernel.h>
@@ -16,6 +17,7 @@
 #include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/phy/phy.h>
+#include <linux/phy/phy-google-usb.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/regmap.h>
@@ -60,11 +62,25 @@
 #define TCA_CTRLSYNCMODE_CFG1_OFFSET 0x24
 #define TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL GENMASK(19, 0)
 #define TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL_100MS 0x1e85
+#define TCA_CTRLSYNCMODE_DBG2_OFFSET 0x30
+#define TCA_CTRLSYNCMODE_DBG2_CTRL_IF_OVRRD_EN GENMASK(11, 0)
+#define TCA_CTRLSYNCMODE_DBG2_CTRL_IF_OVRRD_VAL GENMASK(27, 16)
+#define CTRL_IF_OVRRD_SS_RXDET_DISABLE BIT(3)
 #define TCA_PSTATE_0_OFFSET 0x50
 #define TCA_PSTATE_0_UPCS_LANE0_PHYSTATUS BIT(8)
 
+/* USB3_CORE */
+#define SUP_DIG_MPLLA_OVRD_IN_0_OFFSET 0x12
+#define SUP_DIG_MPLLA_OVRD_IN_0_MPLLA_EN_OVRD_VAL BIT(0)
+#define SUP_DIG_MPLLA_OVRD_IN_0_MPLLA_EN_OVRD_EN BIT(1)
+
+#define SUP_DIG_ASIC_OUT_0_OFFSET 0x98
+#define SUP_DIG_ASIC_OUT_0_MPLLA_STATE BIT(1)
+
 #define GPHY_TCA_DELAY_US 10
 #define GPHY_TCA_TIMEOUT_US 110000
+#define GPHY_MPLLA_DELAY_US 10
+#define GPHY_MPLLA_TIMEOUT_US 10000
 
 enum google_usb_phy_id {
 	GOOGLE_USB2_PHY,
@@ -158,6 +174,7 @@ struct google_usb_phy {
 	unsigned int usb2_cfg_offset;
 	void __iomem *usbdp_top_base;
 	void __iomem *usb3_tca_base;
+	void __iomem *usb3_core_base;
 	struct google_usb_phy_instance *insts;
 	/*
 	 * Protect phy registers from concurrent access, specifically via
@@ -225,6 +242,22 @@ static int wait_tca_xa_ack(struct google_usb_phy *gphy)
 	return ret;
 }
 
+static void set_ss_rxdet_disable_override(struct google_usb_phy *gphy, bool ovrd_en)
+{
+	u32 reg;
+
+	reg = readl(gphy->usb3_tca_base + TCA_CTRLSYNCMODE_DBG2_OFFSET);
+	if (ovrd_en)
+		reg |= FIELD_PREP(TCA_CTRLSYNCMODE_DBG2_CTRL_IF_OVRRD_EN,
+				  CTRL_IF_OVRRD_SS_RXDET_DISABLE);
+	else
+		reg &= ~FIELD_PREP(TCA_CTRLSYNCMODE_DBG2_CTRL_IF_OVRRD_EN,
+				   CTRL_IF_OVRRD_SS_RXDET_DISABLE);
+	reg &= ~FIELD_PREP(TCA_CTRLSYNCMODE_DBG2_CTRL_IF_OVRRD_VAL,
+			   CTRL_IF_OVRRD_SS_RXDET_DISABLE);
+	writel(reg, gphy->usb3_tca_base + TCA_CTRLSYNCMODE_DBG2_OFFSET);
+}
+
 static int program_tca_locked(struct google_usb_phy *gphy)
 	   __must_hold(&gphy->phy_mutex)
 {
@@ -392,6 +425,12 @@ static int google_usb3_phy_init(struct phy *_phy)
 	set_pmgt_ref_clk_req_n(gphy, true);
 	struct google_usb_phy *pmgt_ref_clk_req_dev __free(pmgt_ref_clk_req_n) = gphy;
 
+	/*
+	 * STAR 6887553: mask Type-C requests until the first controller soft
+	 * reset has completed
+	 */
+	set_ss_rxdet_disable_override(gphy, true);
+
 	ret = clk_bulk_prepare_enable(inst->num_clks, inst->clks);
 	if (ret)
 		return ret;
@@ -472,6 +511,107 @@ static const struct phy_ops google_usb3_phy_ops = {
 	.power_on	= google_usb3_phy_power_on,
 };
 
+/**
+ * google_usb3_phy_set_ss_rxdet_disable_override - control ss_rxdet_disable override
+ * @_phy: initialized USB3 PHY
+ * @ovrd_en: true to override ss_rxdet_disable to 0, false to release it
+ *
+ * Part of the Synopsys STAR 6887553 workaround. Hold enabled across a
+ * controller soft reset to mask TCA requests.
+ *
+ * Context: Any context.
+ * Return: 0 on success or if @_phy is NULL.
+ */
+int google_usb3_phy_set_ss_rxdet_disable_override(struct phy *_phy, bool ovrd_en)
+{
+	struct google_usb_phy_instance *inst;
+	struct google_usb_phy *gphy;
+
+	if (!_phy)
+		return 0;
+
+	inst = phy_get_drvdata(_phy);
+	gphy = inst->parent;
+
+	set_ss_rxdet_disable_override(gphy, ovrd_en);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(google_usb3_phy_set_ss_rxdet_disable_override);
+
+/**
+ * google_usb3_phy_mplla_force_off - force the ComboPHY MPLLA off
+ * @_phy: initialized USB3 PHY
+ *
+ * Part of the Synopsys STAR 6887553 workaround. Call before asserting the
+ * soft reset and undo with google_usb3_phy_mplla_override_release().
+ *
+ * Context: Any context.
+ * Return: 0 on success or if @_phy is NULL, or -ETIMEDOUT on timeout.
+ */
+int google_usb3_phy_mplla_force_off(struct phy *_phy)
+{
+	struct google_usb_phy_instance *inst;
+	struct google_usb_phy *gphy;
+	u16 reg;
+	int ret;
+
+	if (!_phy)
+		return 0;
+
+	inst = phy_get_drvdata(_phy);
+	gphy = inst->parent;
+
+	reg = readw(gphy->usb3_core_base + SUP_DIG_MPLLA_OVRD_IN_0_OFFSET);
+	reg &= ~SUP_DIG_MPLLA_OVRD_IN_0_MPLLA_EN_OVRD_VAL;
+	reg |= SUP_DIG_MPLLA_OVRD_IN_0_MPLLA_EN_OVRD_EN;
+	writew(reg, gphy->usb3_core_base + SUP_DIG_MPLLA_OVRD_IN_0_OFFSET);
+
+	ret = readw_poll_timeout_atomic(gphy->usb3_core_base + SUP_DIG_ASIC_OUT_0_OFFSET,
+					reg, !(reg & SUP_DIG_ASIC_OUT_0_MPLLA_STATE),
+					GPHY_MPLLA_DELAY_US, GPHY_MPLLA_TIMEOUT_US);
+	if (ret) {
+		dev_err(gphy->dev, "wait for mplla off timed out\n");
+		return ret;
+	}
+
+	/* Let the MPLLA settle before the controller reset is asserted */
+	udelay(10);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(google_usb3_phy_mplla_force_off);
+
+/**
+ * google_usb3_phy_mplla_override_release - hand the MPLLA back to the ComboPHY
+ * @_phy: initialized USB3 PHY
+ *
+ * Part of the workaround for Synopsys STAR 6887553. The DWC3 glue calls this
+ * once the controller soft reset has been initiated.
+ *
+ * Context: Any context.
+ * Return: 0 on success or if @_phy is NULL.
+ */
+int google_usb3_phy_mplla_override_release(struct phy *_phy)
+{
+	struct google_usb_phy_instance *inst;
+	struct google_usb_phy *gphy;
+	u16 reg;
+
+	if (!_phy)
+		return 0;
+
+	inst = phy_get_drvdata(_phy);
+	gphy = inst->parent;
+
+	reg = readw(gphy->usb3_core_base + SUP_DIG_MPLLA_OVRD_IN_0_OFFSET);
+	reg &= ~SUP_DIG_MPLLA_OVRD_IN_0_MPLLA_EN_OVRD_EN;
+	writew(reg, gphy->usb3_core_base + SUP_DIG_MPLLA_OVRD_IN_0_OFFSET);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(google_usb3_phy_mplla_override_release);
+
 static struct phy *google_usb_phy_xlate(struct device *dev,
 					const struct of_phandle_args *args)
 {
@@ -570,6 +710,12 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(gphy->usbdp_top_base),
 				    "invalid usbdp top\n");
 
+	gphy->usb3_core_base = devm_platform_ioremap_resource_byname(pdev,
+								     "usb3_core");
+	if (IS_ERR(gphy->usb3_core_base))
+		return dev_err_probe(dev, PTR_ERR(gphy->usb3_core_base),
+				    "invalid usb3 core\n");
+
 	gphy->usb3_tca_base = devm_platform_ioremap_resource_byname(pdev,
 								    "usb3_tca");
 	if (IS_ERR(gphy->usb3_tca_base))
diff --git a/include/linux/phy/phy-google-usb.h b/include/linux/phy/phy-google-usb.h
new file mode 100644
index 000000000000..323616715f6a
--- /dev/null
+++ b/include/linux/phy/phy-google-usb.h
@@ -0,0 +1,38 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * phy-google-usb.h - Google USB PHY interface for the Tensor DWC3 glue
+ *
+ * Copyright (C) 2026, Google LLC
+ */
+
+#ifndef __PHY_GOOGLE_USB_H
+#define __PHY_GOOGLE_USB_H
+
+#include <linux/errno.h>
+#include <linux/types.h>
+
+struct phy;
+
+#if IS_ENABLED(CONFIG_PHY_GOOGLE_USB)
+int google_usb3_phy_set_ss_rxdet_disable_override(struct phy *phy, bool ovrd_en);
+int google_usb3_phy_mplla_force_off(struct phy *phy);
+int google_usb3_phy_mplla_override_release(struct phy *phy);
+#else
+static inline int google_usb3_phy_set_ss_rxdet_disable_override(struct phy *phy,
+								bool ovrd_en)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline int google_usb3_phy_mplla_force_off(struct phy *phy)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline int google_usb3_phy_mplla_override_release(struct phy *phy)
+{
+	return -EOPNOTSUPP;
+}
+#endif
+
+#endif /* __PHY_GOOGLE_USB_H */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

