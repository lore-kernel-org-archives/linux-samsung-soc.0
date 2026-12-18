Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589176;
	b=v7yhUsTtRrFY9PcePPPV5H8TpI7/pUHgz0TvXaJrX/zLVfpFLBHOUfMjyEQmw3TQjYew
	 vHuMyLbAJ7qkvKJe7pHKypd1RLMVtoj+RjV/X0JH0Yi+6j76xOSK1dhtJaCPmzjNA5Gdd
	 ngT056R9APVn8N4Noo7+xY+fBAtCtBtjJV0d7Bf2WfAyOP6Zey9JN00+EttzeXAhHY/EN
	 XWnjb6JMPuWt1+y1clkPCv9Xz34jq9LRrnLgSj7ZC8rJXIdGn1dKsaDHn75+HTejLjlmA
	 jhiPBuaF54JaQSuk3wBJ2bJmYcf5W/migZOwd8ZIRtuILtGzf2dbSsgWf8uq8CJg4PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rHrvoPlINlWFrrwXsug7fE/vQSEvWgRdIjxZSsP72OQ=;
	b=3B/JZa19gbS/XSjgU1VpN5VZkXW240fxhwYp3/ij0gPaqWY0V3HZHnYJFU60ski+dJHs
	 VqpLOAnDcEyhEWKt18QTDwGwwVNqxBCjX+qgUvIsfjO1/sBb4PX6Xz1nv4KNz6BSg/PZX
	 8T2u/hJlhYFO3/u23RDpEiXJ3q8MJvZTaLRq058X5UidXXaw3sxRbIzn/uas5/oR2gxfi
	 GiB6tYmpNE73yat5xIaoxiqhzpGoETeMvtH426pIi5/YFAK4/SgNOQ+AVrD18E/q364Y8
	 DCZ2c1t1RvmqE38ZOE2h26JTwm3F2wgTnVx6XIm3QRaRzFBtE2EUnSgi/DTe/aTP4zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HH7SGE4a;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31620606A336
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 10:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31620606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HH7SGE4a
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso311469266b.3
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 02:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589173; x=1798193973; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHrvoPlINlWFrrwXsug7fE/vQSEvWgRdIjxZSsP72OQ=;
        b=HH7SGE4aMYxTJIdhuiKNkRtB/U/IJJKzQi71vPx6amLqEmOGURK9j/b0pfJk88ztQU
         GnJ/rqjVfmLL1YzDDPyeGSItWWEIyvIDOVk/OKmVAqef2VusvUZmbjI/n4/yXKLtta/y
         Ql90Bs4KO2v0/lpY6ZKtb+LtOWB3qcoeC5TVcqIDr5OTtiKlahG6s7FmjO5lPOrSnSgz
         pCl4gua6io27ucSI/Vn/b6kFVug4l98l5oHxSB8oR/ETc2yLG/gLNqdD/4+umcfuP+Oz
         tGS+1o6aRZaA98ag/RYdAz6OkQeGF3OWbAEwQbXiT5fWQeWZjMx5Njcb1zRC3Bo0zddO
         q62Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589173; x=1798193973;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHrvoPlINlWFrrwXsug7fE/vQSEvWgRdIjxZSsP72OQ=;
        b=dJJEelWR+dPzvHv4EkIB8yw45QGDAwXGUiY5uYP6ery2xV2SpUr1Q1Se0BCeG+SwzO
         yOZJnGZkvmjEnQ8fg6p5x2/KEO1JBsnRTNpUmlzjALp38mWAX8qckpyYhSXyDQBHDWpE
         7dfhXxrxX8bJMQrDhMHa3zH0MrjNn3c+p2LtnaFxPCkDff8El/N0XH52zAR2wvoD1e9o
         qduVmHnkXaEFv8B83+rpVjRhCluhHtyvCWSS6qxP8elLilpHQxviDnuTIAPPJ/SPwnvm
         ei4FB/UP1HMILmUZKW610InVokKieO7qzBsQq0c86hWIFGMYMe9VtTN70HyLPAzTepA7
         Rz3w==
X-Forwarded-Encrypted: i=1; AL+hErFzFrnapFfuiO9P0rgdhq77a/tgyr/weziZ92fU7yzPm3tJr+cuGE4kFpHzn9W4RYDOsWj4eY+3YqcCMye9sFcZvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzvpLF737PM/h801NUYdsAPLybR+hrwtOD/FWiL/BpLyG6FX7F
	glkofenEJ5Pgx0iE7O8c07H0X8c6xuJwrd7cHV3AKp4vlPY9JMMVpLd1MjGSm5Wl0VI=
X-Gm-Gg: AZFdTZc3+WbtyEosv5DEA1Ms08d/PnLlx9oS4lfrYrF4ZJyj8YdobT72AOnpqKWdJ/5
	hnw4lseB2r6mgd79CBSoU3TpVV3xQ58smdtXslntXmTZdm7HW/h2Vt3IzjcvW4b4pFYZ9BGkMsJ
	OQaGgvWaOMgqXJJ9FvM4KFXaiEafB+l43qE4Cc5myxKCE8OYZA48d6k+7QRotedN/j/etltMi0W
	mT2gMAe0NVQA+sEH3kDfU0NwCdZ87neDOd8fQOo6n2uhiW60KJjq9wUVJMUp55907w/OSL4kVhN
	Kvt9p3XZ6YSFLw7bThmnEELyqmo8v24jKrPOgHCOgYifDntixefcRmFXdf/nYzSFsplZYcnQ3Hi
	I4W9pcoqZwB5VPu9AxKM7iwqX7sVplK+fwPs0XGeXLO7/r2UYaPDpl6pize9XzU1BFTVSlpwASU
	KsC1ScK4TAp/LoKA9E1YaI6XM9lDshzy1Mg9SIZNBn45LbIg6rLKyHtOss6e80Gpownr1V9NzVZ
	GFG+kTncYKZCUUvv7j1w7+ZDlpsWxkK1a1g+zvz/x+9E8ED4hq6zNMV6ety1hJ1t9XCQedIwfE8
	vUxFjhoB8sFoSvLKY0VLDXuLr3ceQvQ9tPa1FGmP2f3LxUSl+/VPQMMby7dCVFg6EhwJvpbH08b
	4zGmK+5DcKLL8XHIR0MYeQvdHDj5ev+NHtIgK8Cs=
X-Received: by 2002:a17:907:8e88:b0:c55:5eb6:7ee8 with SMTP id a640c23a62f3a-c56a37692fbmr367499566b.42.1797589173451;
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm26258666b.32.2026.12.18.02.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:19:31 +0000
Subject: [PATCH v4 1/2] phy: exynos5-usbdrd: gs101: re-init PIPE3 on
 orientation change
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-gs101-usb-phy-orientation-v4-1-21a630cee35f@linaro.org>
References: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
In-Reply-To: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 RD Babiera <rdbabiera@google.com>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, phone-devel@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

The SS lane mux on gs101 is programmed only when the PIPE3 phy is
initialized, based on the Type-C orientation known at that time.
The orientation switch callback just stores the new orientation and
relies on the USB controller to exit and re-initialize the phy, which
only happens if DWC3 enters runtime suspend.

If a cable is connected during boot, the phy is initialized before the
TCPC reports the orientation (e.g. ~4.0s vs. ~5.3s on Pixel 6), so the
lanes are programmed for TYPEC_ORIENTATION_NONE, i.e. as if reversed.
DWC3 doesn't runtime suspend while the cable stays connected (and
runtime PM is forbidden by default anyway), so the phy is never
re-initialized and the link comes up in high-speed only.

Re-run the PIPE3 init from the orientation switch callback if the
PIPE3 phy is initialized and not currently locked for the requested
orientation. Rewriting the lane mux registers alone isn't sufficient,
the link still comes up in high-speed only. Re-initialize before
signalling VBUS valid so DWC3 only sees VBUS once the lanes are right,
and only log failures so the TCPM still configures the USB role.

Track the locked orientation separately from the requested one so a
failed re-init is retried on replug, and stop storing
TYPEC_ORIENTATION_NONE on unplug to avoid re-initializing when a cable
is replugged in the same orientation.

Fixes: 09dc674295a3 ("phy: exynos5-usbdrd: subscribe to orientation notifier if required")
Cc: stable@vger.kernel.org # 6.15.x: 2ef1e78ef722: phy: samsung: usbdrd: propagate GS101 PIPE3 lock failures
Cc: stable@vger.kernel.org # 6.15.x
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c | 68 ++++++++++++++++++++++++++++++--
 1 file changed, 65 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index 2186b745d58f..71900530a785 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -509,6 +509,9 @@ struct exynos5_usbdrd_phy_drvdata {
  * @regulators: regulators for phy
  * @sw: TypeC orientation switch handle
  * @orientation: TypeC connector orientation - normal or flipped
+ * @pipe3_orientation: orientation the gs101 PIPE3 phy is currently locked for,
+ *		       or TYPEC_ORIENTATION_NONE if not locked
+ * @pipe3_initialized: gs101 PIPE3 phy is initialized (and not isolated)
  */
 struct exynos5_usbdrd_phy {
 	struct device *dev;
@@ -532,6 +535,8 @@ struct exynos5_usbdrd_phy {
 
 	struct typec_switch_dev *sw;
 	enum typec_orientation orientation;
+	enum typec_orientation pipe3_orientation;
+	bool pipe3_initialized;
 };
 
 static inline
@@ -1713,6 +1718,10 @@ static int exynos5_usbdrd_gs101_pipe3_init(struct exynos5_usbdrd_phy *phy_drd)
 	u32 reg;
 	int ret;
 
+	lockdep_assert_held(&phy_drd->phy_mutex);
+
+	phy_drd->pipe3_orientation = TYPEC_ORIENTATION_NONE;
+
 	exynos5_usbdrd_usbdp_g2_v4_ctrl_pma_ready(phy_drd);
 
 	/* force aux off */
@@ -1737,7 +1746,20 @@ static int exynos5_usbdrd_gs101_pipe3_init(struct exynos5_usbdrd_phy *phy_drd)
 	if (ret)
 		return ret;
 
-	return exynos5_usbdrd_usbdp_g2_v4_pma_check_cdr_lock(phy_drd);
+	ret = exynos5_usbdrd_usbdp_g2_v4_pma_check_cdr_lock(phy_drd);
+	if (ret)
+		return ret;
+
+	/*
+	 * Set these while still holding phy_mutex, so that the orientation
+	 * switch callback can't miss an orientation change.
+	 */
+	phy_drd->pipe3_initialized = true;
+	phy_drd->pipe3_orientation =
+		(phy_drd->orientation == TYPEC_ORIENTATION_NORMAL) ?
+		TYPEC_ORIENTATION_NORMAL : TYPEC_ORIENTATION_REVERSE;
+
+	return 0;
 }
 
 static int exynos5_usbdrd_gs101_phy_init(struct phy *phy)
@@ -1783,6 +1805,11 @@ static int exynos5_usbdrd_gs101_phy_exit(struct phy *phy)
 		ret = exynos850_usbdrd_phy_exit(phy);
 		if (ret)
 			return ret;
+	} else {
+		scoped_guard(mutex, &phy_drd->phy_mutex) {
+			phy_drd->pipe3_initialized = false;
+			phy_drd->pipe3_orientation = TYPEC_ORIENTATION_NONE;
+		}
 	}
 
 	exynos5_usbdrd_phy_isol(inst, true);
@@ -1880,8 +1907,45 @@ static int exynos5_usbdrd_orien_sw_set(struct typec_switch_dev *sw,
 
 	scoped_guard(mutex, &phy_drd->phy_mutex) {
 		void __iomem * const regs_base = phy_drd->reg_phy;
+		bool reinit_pipe3 = false;
 		unsigned int reg;
 
+		/*
+		 * The SS lanes are configured during PIPE3 init, for
+		 * TYPEC_ORIENTATION_NORMAL or else as reversed. If the PIPE3
+		 * phy is initialized already (e.g. the orientation is only
+		 * known after the USB controller probed) and isn't locked for
+		 * the requested orientation (including after a failed re-init),
+		 * initialize it again before signalling VBUS valid to the
+		 * controller. Rewriting the lane mux alone isn't enough for the
+		 * SS link to come up.
+		 *
+		 * TYPEC_ORIENTATION_NONE (unplug) isn't stored: orientation is
+		 * what the next PIPE3 init will program, and pipe3_orientation
+		 * is what the lanes are currently locked for (or NONE if a
+		 * previous init failed).
+		 *
+		 * Don't return an error, so that the Type-C port manager still
+		 * configures the USB role.
+		 */
+		if (orientation != TYPEC_ORIENTATION_NONE) {
+			phy_drd->orientation = orientation;
+			if (phy_drd->pipe3_initialized &&
+			    phy_drd->pipe3_orientation != orientation)
+				reinit_pipe3 = true;
+		}
+
+		if (reinit_pipe3) {
+			const struct exynos5_usbdrd_phy_config *cfg =
+				phy_drd->phys[EXYNOS5_DRDPHY_PIPE3].phy_cfg;
+
+			ret = cfg->phy_init(phy_drd);
+			if (ret)
+				dev_warn(phy_drd->dev,
+					 "Failed to reconfigure SS lanes: %d\n",
+					 ret);
+		}
+
 		if (orientation == TYPEC_ORIENTATION_NONE) {
 			reg = readl(regs_base + EXYNOS850_DRD_UTMI);
 			reg &= ~(UTMI_FORCE_VBUSVALID | UTMI_FORCE_BVALID);
@@ -1900,8 +1964,6 @@ static int exynos5_usbdrd_orien_sw_set(struct typec_switch_dev *sw,
 			reg |= HSP_VBUSVLDEXTSEL | HSP_VBUSVLDEXT;
 			writel(reg, regs_base + EXYNOS850_DRD_HSP);
 		}
-
-		phy_drd->orientation = orientation;
 	}
 
 	clk_bulk_disable_unprepare(phy_drd->drv_data->n_clks, phy_drd->clks);

-- 
2.98.0.rc1.299.g237ac43ce3-goog

