Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815747;
	b=pTXJ7ksYPNEAHD4nUa45IFTqu92A4tTnXSic67Y7O2mmRoBZS1FqDrSVJZOz8ni9B0i3
	 QpAFCSVlOaGlOeFqPEZStKha0PLm5jxKJ/SHmtGz8+1LnHoRNzm32kPWlJgdZInhIl7Hm
	 BKz002cMPSVub9n1PbjAmaKalMP3PAykUy6dS/zMoC0L86doV/fAD7tlXsw5Vli1bkyWs
	 HisLkm1ja+xUYjcmM8fTKNEfjmqZzLV3uxxm53/4A03YyKRqoAifZJMLkx+X+s9Gl9DNd
	 1qvKPkUYZXYbn6JcH6gGtm34QYx7jhJe3VHbWNgHXJcPWNlYAASxuh53rziS8tZ3pXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=EpyGjLG2XG126kzOeaxKapFG6zqBxVL4urIqQ0qvV18=;
	b=TYkaL4Ny+nM08p2XuC12ZSHNoKZqSVUsZPCXyDPLvE2c9UTEWpAwvla5zTBXUCVO0yVW
	 HWwjElr4fXSa0GVm2PxpsqQO41YY3OUkn120STC27UDR7yG2psEPHSL4X4OC8XtbxH+AH
	 FVFiiO66W+NQc2eoEOWAqiZVAsuq2X5col7BWIjN9nkKeY06eNLrSz2JLbgCU+/+xdHrN
	 Wez0XMiWn0o/BbCcwa0cS7+8f76Dj+18P0JHTwTU/NDCp0FVbaGJHqIQ0hibb2AFhfZqS
	 cYzniWcfGvW6O9osOZ+diE3+bij9ZKQ0NN+zDwjSWE5GtCl2PXGRok1Z58MH+fqVbbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HvAYdTEs;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D947D606A682
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 11:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D947D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HvAYdTEs
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so122418466b.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 09 Dec 2026 03:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815745; x=1797420545; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EpyGjLG2XG126kzOeaxKapFG6zqBxVL4urIqQ0qvV18=;
        b=HvAYdTEsBdTCjcMp+0konyINRTx3OAkb3WM5mdQsF13a48ysc2SWpnEmoAGQ60OiGd
         Irq6fAWQd018iK06Lp1BuSqgpg/DSp4uwsWtjB3GrDVw8biC/v8kWhFM0mTaSMqn8AL7
         jMekZJmpLemmu0KuXVCq6DEqV/K54BM1r4RZRZrtAWhLlOdnMbwMDuLB3nEbuLGE9uFJ
         ZFlbI2x3RNGUTOKKdfuF4BusPACe/0dWHGFw6pyt47q6XzQ45hlAmAQcqXzcX579QApC
         zKvqZLVnQkykfvbUg1MC2R3GuzCetM06nNyf7WMJPhjaCQ+fGDIxBxqCCAXZqdk55dEs
         2z6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815745; x=1797420545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EpyGjLG2XG126kzOeaxKapFG6zqBxVL4urIqQ0qvV18=;
        b=alFe5TicCX1/lKBYhCG9ykEwHDH3SzhVKXX5VBGXYxWQQmjmkAfA2H0fonkEynLwfu
         +eNeyGtCMh6eWDCfsIY0/5s1tX6VhVGwCBr1QXjpivnffmraa5TftHw1Kv6+Enw6F22Q
         YgPFi2GmIAZqysyQ712IJmNQWqbiF0g60x87GQYCfya/0XBuXv6Y4bc3m8AKYwHGDCQ3
         kNaJ2hIkLnRe9OZhqSBb45mCvxeWOf+J36JpEDvdJxXQVV1syI0+V4L/itb28GqWgmFj
         0JY8mESPrGBHWDT5NZlf5XHS9kjlt9jJPRrBF5uIhNo04QzvEsbJHyA4HQH20NYgimxs
         lZkA==
X-Forwarded-Encrypted: i=1; AL+hErHF2vTcrA2yWenVZJq+Nue6rBDGYWsABJFQ1c3Sf+eFDYmex+Aq98h0mY6njIEzHA5brMcxH1d3I89T1icDquhLfg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8o5uULZVandAWKtzQ/VnNgkyCr98Lp17lDTAxXQDU8Pxg589Li
	z2Mnt/Qj3U+ak3Gz0nUH/JnaNgnt+cYYcY2hysQP4wyKNxnVJsGt4BIKmDKV8vs0EKs=
X-Gm-Gg: AZFdTZdA0l02kk/lNYvP0rUHoJOtZiyvLSQXmW2E7azIe95TwjPXYPy3/eat5S9Borb
	fGKj7RDUxujoKL12T+OUsEoGYDKU4SAM1EyMTYxryk3XdrqEIdSuipenl8g9drLJOeUh4+3zMP1
	WeOzCxnrgtCc4LMqKGwLUYDImsfARe63Wtvv4EKl9/lJqooPRk48lwVqUQvqhC8l+6tpuS5cB3P
	zwwsClfW0ln8FIwMbvm9KaVfOYr35d4pmMHy3CvTiF9KLp77x3h5MDozpHnbzVYdzww9lXSf2Tm
	bCOekQCMqyZ3O9A5E1xmdBIyJt6ztYbpaZUD+Tr0DATEepynzlipSrOeGdJaVqLNKhyppwy6T72
	qtUZUsqggdeVmbNmM7HauHquQGchLwlsPH3MdANFDY/gYryJIB0dxt7c3CBlyIJRMP9NF0GEIMz
	/S2fHJdMND95nSOr4fDZugmD10TKwdhWtuCP0y6SfD6mSmIGL+JqA6c8kLmVZfnAdfiSAuq3g8l
	5XQmxZgKMugsBWq8M6gLe/YGm1RN3zYamQCTcYPcqdM08wlj6E0WtL3+XC2SD/a6o5QyynbbeMP
	ddvkUQfWAgG4yk8bLlL+dSYsD+SmiXroeQWLlSh0RAfWU3WY15EyK7wwDw5eVwGe36muAoayhm4
	AaBXrsgYiQs6Mp7PnaQ==
X-Received: by 2002:a17:907:3f23:b0:c52:bdbc:5860 with SMTP id a640c23a62f3a-c5596065e82mr176064066b.12.1796815745432;
        Wed, 09 Dec 2026 03:29:05 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm70635066b.20.2026.12.09.03.29.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:29:05 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 11:29:03 +0000
Subject: [PATCH v3 1/2] phy: exynos5-usbdrd: gs101: re-init PIPE3 on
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
Message-Id: <20261209-gs101-usb-phy-orientation-v3-1-8ab2712ba449@linaro.org>
References: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
In-Reply-To: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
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
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.14.3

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
PIPE3 phy is initialized and its lanes are programmed for the other
orientation. Rewriting the lane mux registers alone isn't sufficient,
the link still comes up in high-speed only with that. Re-initialize
before signalling VBUS valid, so that DWC3 only sees VBUS once the
lanes are right. A failure is only logged, so that the TCPM still
configures the USB role.

Mark the PIPE3 phy as initialized in the same critical section that
programs the lanes, so that an orientation change can't get lost in
between.

Also stop storing TYPEC_ORIENTATION_NONE on unplug, so that the stored
orientation always describes the lanes: while the PIPE3 phy is
initialized, they stay programmed for it, and when the phy is
initialized again after phy_exit(), which gates its power, they are
programmed from it. This avoids re-initializing the PIPE3 phy when a
cable is plugged in again in the same orientation and the phy stayed
initialized.

Cc: stable@vger.kernel.org # 6.15.x: 2ef1e78ef722: phy: samsung: usbdrd: propagate GS101 PIPE3 lock failures
Cc: stable@vger.kernel.org # 6.15.x
Fixes: 09dc674295a3 ("phy: exynos5-usbdrd: subscribe to orientation notifier if required")
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c | 61 ++++++++++++++++++++++++++++++--
 1 file changed, 58 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index 2186b745d58f..ccaf0f27c4c8 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -509,6 +509,7 @@ struct exynos5_usbdrd_phy_drvdata {
  * @regulators: regulators for phy
  * @sw: TypeC orientation switch handle
  * @orientation: TypeC connector orientation - normal or flipped
+ * @pipe3_initialized: gs101 PIPE3 phy is initialized (and not isolated)
  */
 struct exynos5_usbdrd_phy {
 	struct device *dev;
@@ -532,6 +533,7 @@ struct exynos5_usbdrd_phy {
 
 	struct typec_switch_dev *sw;
 	enum typec_orientation orientation;
+	bool pipe3_initialized;
 };
 
 static inline
@@ -1713,6 +1715,8 @@ static int exynos5_usbdrd_gs101_pipe3_init(struct exynos5_usbdrd_phy *phy_drd)
 	u32 reg;
 	int ret;
 
+	lockdep_assert_held(&phy_drd->phy_mutex);
+
 	exynos5_usbdrd_usbdp_g2_v4_ctrl_pma_ready(phy_drd);
 
 	/* force aux off */
@@ -1737,7 +1741,17 @@ static int exynos5_usbdrd_gs101_pipe3_init(struct exynos5_usbdrd_phy *phy_drd)
 	if (ret)
 		return ret;
 
-	return exynos5_usbdrd_usbdp_g2_v4_pma_check_cdr_lock(phy_drd);
+	ret = exynos5_usbdrd_usbdp_g2_v4_pma_check_cdr_lock(phy_drd);
+	if (ret)
+		return ret;
+
+	/*
+	 * Set this while still holding phy_mutex, so that the orientation
+	 * switch callback can't miss an orientation change.
+	 */
+	phy_drd->pipe3_initialized = true;
+
+	return 0;
 }
 
 static int exynos5_usbdrd_gs101_phy_init(struct phy *phy)
@@ -1783,6 +1797,9 @@ static int exynos5_usbdrd_gs101_phy_exit(struct phy *phy)
 		ret = exynos850_usbdrd_phy_exit(phy);
 		if (ret)
 			return ret;
+	} else {
+		scoped_guard(mutex, &phy_drd->phy_mutex)
+			phy_drd->pipe3_initialized = false;
 	}
 
 	exynos5_usbdrd_phy_isol(inst, true);
@@ -1880,8 +1897,48 @@ static int exynos5_usbdrd_orien_sw_set(struct typec_switch_dev *sw,
 
 	scoped_guard(mutex, &phy_drd->phy_mutex) {
 		void __iomem * const regs_base = phy_drd->reg_phy;
+		bool reinit_pipe3 = false;
 		unsigned int reg;
 
+		/*
+		 * The SS lanes are configured during PIPE3 init, for
+		 * TYPEC_ORIENTATION_NORMAL or else as reversed. If the PIPE3
+		 * phy is initialized already (e.g. the orientation is only
+		 * known after the USB controller probed) and the lanes have
+		 * to change, initialize it again, before signalling VBUS valid
+		 * to the controller. Rewriting the lane mux alone isn't enough
+		 * for the SS link to come up.
+		 *
+		 * TYPEC_ORIENTATION_NONE (unplug) isn't stored: while the PIPE3
+		 * phy is initialized, phy_drd->orientation is what the lanes are
+		 * programmed for, otherwise it is what the next PIPE3 init will
+		 * program.
+		 *
+		 * Don't return an error, so that the Type-C port manager still
+		 * configures the USB role.
+		 */
+		if (orientation != TYPEC_ORIENTATION_NONE) {
+			bool was_normal = (phy_drd->orientation ==
+					   TYPEC_ORIENTATION_NORMAL);
+			bool is_normal = (orientation ==
+					  TYPEC_ORIENTATION_NORMAL);
+
+			reinit_pipe3 = (phy_drd->pipe3_initialized &&
+					is_normal != was_normal);
+			phy_drd->orientation = orientation;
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
@@ -1900,8 +1957,6 @@ static int exynos5_usbdrd_orien_sw_set(struct typec_switch_dev *sw,
 			reg |= HSP_VBUSVLDEXTSEL | HSP_VBUSVLDEXT;
 			writel(reg, regs_base + EXYNOS850_DRD_HSP);
 		}
-
-		phy_drd->orientation = orientation;
 	}
 
 	clk_bulk_disable_unprepare(phy_drd->drv_data->n_clks, phy_drd->clks);

-- 
2.56.1.987.g2ec0ab4260-goog

