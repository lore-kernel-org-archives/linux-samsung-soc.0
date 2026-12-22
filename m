Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970134;
	b=F9AlsTpPQGoN2LdQOLbu5SWTNWNlH6CipePZVhU6inmQD3srryqiQgq34WRXruh5Ov87
	 D2B+lbB79DxPIbSxZmsJUdjLvVXaF3fQjZCPvTfcs+6w/o+ym6SOu3fHp9iR5egA4Rji4
	 rSD08JPVhmZ1I4bHb5PR/cEblpRC1ubFieL9wZHFl7vt0euYiCccbdRBb5dCVde/dFx8e
	 zZZOQ+Qe3Zi+S9sIQe9b5RBAS5EjIP7C0OlYTsJoBVnlOdZjHMC/j1sLJwLmTQ1PWhO/R
	 y8hxJI6ofQKNAuk3noMlpN1RgqVyqcc3sr+8O0R5xNYCPpwN7yH+w44LYwkm4I4v7Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=w1JUmB9rECv/TNb9drB8MyjHZ59MyHFyYNPZmgiOZOc=;
	b=nQMoChPpeYk55VSfisHsALZKCeJ+Qhex1+J4OL8vhnyVeUD9XLWGB7FHQBeRrZavBxxF
	 B70hRFIaLyufHiE8IUejnWQeiYWuXIg390/XXodZP0sFC6Nrpbb70M7QwZeUy3roTuAux
	 NKHhkqe7VayfhAXbkpYee1LRVW1MriK1bFRTOQ9MzW6VS7Z/RzN6+/rMlRQPQcqD/jqoW
	 fJhKDwR+yU+tFdFVo3TPAeDlnV1TdY3FM/XHTFxqDlWasNa2G/U/n2Oav2xvwzkFbrrqm
	 u1U3KL7Yy9/NNx2IpwvTRP+zHg/MDuzGnPSzinocSCi0OMKiMy7n2obj/ygynSkKetg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AFujgY1T;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C00606A334
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 20:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C00606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AFujgY1T
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c56c8410f28so248929166b.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 12:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970133; x=1798574933; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1JUmB9rECv/TNb9drB8MyjHZ59MyHFyYNPZmgiOZOc=;
        b=AFujgY1TaXyySedUC/eTbusBiBpt4/Nsm/mOZoXR/eUKkcCMzvyP3g1tvMsKEZ6G3Y
         xYWDGtJ664tBzWO57gxxRfJY0NpkX6L6HZnJ7hThZvmHMjaUvWMMGXpbcWj39ygzHf0V
         wsG0f3knhwHoExg64O0SeJAN02KrEFg2no2EzXidg1indPct24XuKXgseasMNy8IqM/J
         MXNDrQvne62/Q3xsLzkFsZMrxzld8P05iSYKjl16qNFLBiklfzNoLOBMNG7AJHDTYmfj
         i6dRsJ/ALlD2Lyd1pdzkGTV1ubmHdKLQhU9pNZSkgjdmLuYQpp7mjwX+iG/+TZlqDNfd
         XPLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970133; x=1798574933;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1JUmB9rECv/TNb9drB8MyjHZ59MyHFyYNPZmgiOZOc=;
        b=MAX/5c7RsqPs5aublu+9wntCmbV2h29Vf4tG8k1aIJnYKbXW7ChaqRg9Af9+ryWE/4
         zzkXegveLeJineXo8omLcdETNuc/vNPh1V0saOiuPORMb0Q8t9o4NC3ptKIjjIC0JQai
         +wPdHQXwZe44akW3BeJTEIfC2A2nEQJJI1Bw8zt0F53BAPKEyw65jtreLvXZ70FGKRs6
         1ei4GUZ3rSJNpL/9wQrkv9pP6EJAsO+Yxt4UM6NkY8LQkcqCLU/vFcSwXad06MfLIM2x
         QVd5gQBmSzye7XHiGdjwsSj1r+kFX4tUjpYIkv/pVNf2qzLeEfIo4RGU7qLvhWUAfM3v
         upLA==
X-Forwarded-Encrypted: i=1; AL+hErFAMpuzt5ezYsieJ+xyrhEj9lXb4kaJ00dXJPQTpWiU+r31/Dml2bTQwVskJQcgd4u/Lt7ysjGBiZdyXE6SZZ8L/Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLRlb+r5VEB0C05vguEIVMC+rTIOMEukUOBpRDadBVliDwgH0S
	PtTM4JdpOkJSYaxWI2Yt7b4MHMZv7LHNOfLq2VSEhW1KIrVyBQx5/LjcmknUPEOjwzg=
X-Gm-Gg: AZFdTZeOGHsHZOYDp0V9AglTZe1n0YRna2oAJsqWYHPWxswMCuv7Rpzb8Rf9e8KUsTP
	qBTPGLLvNFigLBhDqN+Y6rihXd2bryArzCI7LRQAMuaXJHv/d4ZzjHa4qtFhqW3hDKtN5Bo/M36
	ZUR3+/PEaJFYM6gVpboEBnQx4+f5+07g/7bUE/ThBxhwx0J1vju64oOXmuOf6M9p12e8JxnH+f7
	aYgBWHHSvbd75dGPWKW+l732WLTJfhM7+NuhluV8ayg9ZAr6kZXprxbwnQ/e2zFUdR6yZWyduNw
	ivrv6O5zed9OOvB2E29g+R1rON8WgFgS9PL0FulbS/7eUCl+/RQeNZj4lfRcW/3Hgu28B7pHrY1
	OXES1hDe8yp4CIE8tAloq2setWmNfi5IB2tCZ3GIeW/viLB5o7DaWRUCVLr0cDgTUtA4GJbUM2E
	iKARBQAcGFeKly2sMwi3374s/XW+xP6jPkryP9skbcsjtXsYECiJb5RNO/IuTr3DtEYHCzgjA3r
	iq9fz4lmHzASq9BNkIcdbebI+b3YMNFzXRhtk9lHYg6r30/WzYAbLHSozhIex8w/e64HdYG0t/2
	TJA8MmFfRy60XTjj1/W8mBvbcBjPxMCqcEyo8ZLT9sRXhgJndYTL3vPfh0vpM/X+CmDya8SqYn/
	o/m7iNVYsmb43DHOocfECPXHkN0LAKXeEv1gsxG0=
X-Received: by 2002:a17:907:9d1a:b0:c52:75aa:9bc0 with SMTP id a640c23a62f3a-c59ea7f83cbmr241995066b.11.1797970132767;
        Tue, 22 Dec 2026 12:08:52 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:52 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:46 +0000
Subject: [PATCH 4/4] phy: phy-google-usb: fix premature runtime suspend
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
Message-Id: <20261222-lga-usbphy-rpm-v1-4-e94f1ea817d5@linaro.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
In-Reply-To: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>, Naveen Kumar <mnkumar@google.com>, 
 Joy Chakraborty <joychakr@google.com>, Roy Luo <royluo@google.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

gphy->dev can runtime-suspend while the USB2 or USB3 PHY is still
initialized, causing google_usb_set_orientation() to drop SYS_VBUSVALID
and TCA updates and leaving gphy->dev marked RPM_SUSPENDED while its
clocks and resets remain active.

This is because both PHYs enable clocks, deassert resets, and program
hardware in .init() until .exit(), while the driver relies solely on
external runtime PM references. phy-core holds a runtime PM reference
only across phy_power_on()..phy_power_off(), dropping it right after
phy_init() and before phy_exit(). Without a fw_devlink=rpm supplier
link holding the parent active, gphy->dev can therefore suspend between
phy_init() and phy_power_on() (during dwc3_core_soft_reset()), between
phy_power_off() and phy_exit(), or whenever a consumer suspends while
keeping the PHYs initialized without holding them powered on.

Acquire a runtime PM reference on gphy->dev in google_usb2_phy_init()
and google_usb3_phy_init() outside phy_mutex, and release it via
pm_runtime_put() in google_usb2_phy_exit() and google_usb3_phy_exit().

Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/phy-google-usb.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index c28d6f080840..b1c4af309f9b 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -138,6 +138,8 @@ static inline void google_usb_phy_rst_disable(struct google_usb_phy_instance *in
 DEFINE_FREE(inst_rst_disable, struct google_usb_phy_instance *,
 	    if (_T) google_usb_phy_rst_disable(_T))
 
+DEFINE_FREE(google_usb_phy_rpm_put, struct device *, if (_T) pm_runtime_put(_T))
+
 /*
  * combo_phy_state
  *	COMBO_PHY_IDLE: The ComboPHY has been torn down and USB3 has not completed
@@ -291,6 +293,11 @@ static int google_usb2_phy_init(struct phy *_phy)
 
 	dev_dbg(gphy->dev, "initializing usb2 phy\n");
 
+	ret = pm_runtime_resume_and_get(gphy->dev);
+	if (ret)
+		return ret;
+	struct device *rpm_dev __free(google_usb_phy_rpm_put) = gphy->dev;
+
 	guard(mutex)(&gphy->phy_mutex);
 
 	regmap_read(gphy->usb_cfg_regmap, gphy->usb2_cfg_offset + USBCS_USB2PHY_CFG21_OFFSET, &reg);
@@ -320,6 +327,7 @@ static int google_usb2_phy_init(struct phy *_phy)
 	regmap_write(gphy->usb_cfg_regmap, gphy->usb2_cfg_offset + USBCS_USB2PHY_CFG21_OFFSET, reg);
 
 	retain_and_null_ptr(clk_dev);
+	retain_and_null_ptr(rpm_dev);
 
 	return 0;
 }
@@ -341,6 +349,8 @@ static int google_usb2_phy_exit(struct phy *_phy)
 	reset_control_bulk_assert(inst->num_rsts, inst->rsts);
 	clk_bulk_disable_unprepare(inst->num_clks, inst->clks);
 
+	pm_runtime_put(gphy->dev);
+
 	return 0;
 }
 
@@ -359,10 +369,17 @@ static int google_usb3_phy_init(struct phy *_phy)
 
 	dev_dbg(gphy->dev, "initializing usb3 phy\n");
 
+	ret = pm_runtime_resume_and_get(gphy->dev);
+	if (ret)
+		return ret;
+	struct device *rpm_dev __free(google_usb_phy_rpm_put) = gphy->dev;
+
 	guard(mutex)(&gphy->phy_mutex);
 
 	if (gphy->phy_state != COMBO_PHY_IDLE) {
 		dev_warn(gphy->dev, "usb3 phy init called when combo phy state is not idle\n");
+		/* Keep the runtime PM reference for the matching .exit(). */
+		retain_and_null_ptr(rpm_dev);
 		return 0;
 	}
 
@@ -415,6 +432,7 @@ static int google_usb3_phy_init(struct phy *_phy)
 	retain_and_null_ptr(rst_dev);
 	retain_and_null_ptr(clk_dev);
 	retain_and_null_ptr(pmgt_ref_clk_req_dev);
+	retain_and_null_ptr(rpm_dev);
 
 	return 0;
 }
@@ -434,6 +452,8 @@ static int google_usb3_phy_exit(struct phy *_phy)
 
 	gphy->phy_state = COMBO_PHY_IDLE;
 
+	pm_runtime_put(gphy->dev);
+
 	return 0;
 }
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

