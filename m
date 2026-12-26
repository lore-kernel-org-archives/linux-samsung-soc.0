Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285807;
	b=G35fGR4gUB0MHoN0M44LD7eDdNUw7fCocnoYyAetV2ZKHSDgz8+5XKBx7biUQXTf4lGl
	 dnsjgJSgBbKNsT+y1icM2LQLelcqQ49UgtdhyXSr7OpvGr8LFjsRQ5OMpoZVMJ7FQMLIl
	 qSJH+6jQZEPsVx5zZ1SeArtJrByifYauQnv+ovy4aY3MLOVub/Xgb5sGcT/GR37zdkMg0
	 KiMUPXK6rJTBeCEMUhgxnPVJ/z7vuHe1U8v8MrqPVshgYZ+5fckIVA9JpGYtPSTADc8mZ
	 +c7u2h+Jz5G+tCu8hZoYZ6+DOgB3h0OM6w+f81ChpBrNrEGPWbYlfE9NMV8P5KCkx7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285807;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Sp9R5HLxX7enBUTgP7MZ6siSbMMYwi50cW1XkQpzqKk=;
	b=HDoWt/aZbCi3NobNFzseoP8khMdxn3TM16e1Pz5WX1MBox0xiHR2al3E88L9s7LXJ9wt
	 PTsaANHH2Q8yuLQ/RpfeXUt85aqfwKvdVf8zXUCYUovcDn7lXmxWmFNFIJO4D176MovUQ
	 zVcnZoW9qUD1bZonXGvnft6JlxlqVUmKixaTdUMIv3FPCmd9AlO+2cwCZodAmBRMjRI5S
	 CgRA8lVtKLe0Jbnt8d8T6trYfQ66VDgGET+frnwMTOhilpCOaVoOvqJGuBFxGWoZpD3la
	 z3nHf6up9TtuLFW9ZWQl4iygB+8Jr8KK23cKzDp5zA5/q2FA7+uLXLMVhAOxtzi+hBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrQQ4EoC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C01606A6A8;
	Sat, 26 Dec 2026 11:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrQQ4EoC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285806;
	b=LfTJU/oV2Z2pXohxq48K3+9+zNK2KaH+nWVXqT8Vb8JTbFd0phT+JwLA1pwDBGLP2ru5
	 CoheYO7nOLvBA/yeCG6Vy5TqSPZSi2RN0jRIG31UTVd/sd2yZTIb+QLuJ4bW2hcIhdZg7
	 isO0welqO4RdJruD25IJtM7Qu3gjejv5q4ZaIFfEvtAR13qhlXEN/WQyvGE2FxW+Kz+u/
	 mNeWrsllel1fhXXZcbgEyzZs9lPxFnyVk/AUQdEpaFsRKdzCIs4tnDtogdwjVS1ICCTYF
	 pqSkMxlshq4rWjjLZj4Al7RwHM23hwBYjovguCSFBW0BlabI/Ws9C6d5TSHxbDkfmYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285806;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Sp9R5HLxX7enBUTgP7MZ6siSbMMYwi50cW1XkQpzqKk=;
	b=BlD/ytuIHMkhqpO90+Rgwl1tc9D8vARxPkBmBnW10SNqIFlxdoUDqXbs2dXXKSt9O2iW
	 GYqfhDiJkivv4owTOQ1JASEnlOdF2iuwudM8Om5vo2AKSI35xZmJUpYhNDgYoHMYaBsxM
	 FX+27PrL7p7ZZ6mnBb0wVcXMves8qTqEnZyCdOFEDuJyMuTDspen5E1gU08E5dxyKXCMi
	 ExN3fNPcKXhCDf0FZGbCMKXWIh6Yl5zBl53ynRPW01VMsYlWpP8x9gl2RR4iEv7r6qTRB
	 2x5Hugt3Ja/Brs6ypVWUr9ZPPSCBiyXD/IhOm2xKE3BCsOCjEFJ2+LFamNbxoh9GcGA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D5CE11F000DC;
	Sat, 26 Dec 2026 11:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285806;
	bh=Sp9R5HLxX7enBUTgP7MZ6siSbMMYwi50cW1XkQpzqKk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BrQQ4EoCYZwYNHxbhVR7rKLi3U4FqJqUrrfDrU8vAoNx3Uc1m9pvALVSTROIG4/Pb
	 cYxmEgRfDX2hxKCP7wgRbV8dL1xDZ8Lcl2C2ghf0r22dvJdA03E+MIYVt3p3hhYam+
	 kHYuhw6UsbWp7RrIFrnfWfQ/mbdW+ljjuIGuxQr1Da4r5GYN9IeMfgTElG4ZOQLGvU
	 a+FbsIW6HmStYwtly2wlALK12IeyXaNao+CvOP1XXd1D6Llzu3K6ILa/mMA3ciXOWJ
	 7axzLSAVt3DptpI8C0jmHYCu1qPcBYsrJF+fBrrSBHHTHD9rQAfv3+M4jjFnCDemS8
	 Xep3cxsj9X/iA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 618E157CA3;
	Sat, 26 Dec 2026 11:50:05 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:50:06 +0000
Subject: [PATCH v5 4/5] phy: samsung-usb2: Allow internal links without
 VBUS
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
Message-Id: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-4-e116e4d745e1@gmail.com>
References: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-0-e116e4d745e1@gmail.com>
In-Reply-To: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-0-e116e4d745e1@gmail.com>
To: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 vkoul@kernel.org, peter.griffin@linaro.org, s.nawrocki@samsung.com
Cc: m.szyprowski@samsung.com, linux-arm-kernel@lists.infradead.org, 
 neil.armstrong@linaro.org, linux-kernel@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-phy@lists.infradead.org, mani@kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285802; l=3034;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=Q96llDBicxBvoF//4gzikLDWNNmX+etgPp2wV4W0H/0=;
 b=yFpxffXfxdI2y9TYvcXnvVpD5x9Gfg/geq7jvMdOWwtI7EjkCAT+a99EmeOtmETJndJl43Lnf
 DNaR3fFPo7jBB5DBlgf65Ap3jPpzm+ii6FDMPhD2a5QkRDfR+4nXvja
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

An internal HSIC link has no VBUS supply. Let the SoC configuration
skip acquiring a regulator for such a link. For external ports, use
devm_regulator_get_optional() so missing optional supplies stay NULL
while real errors such as -EPROBE_DEFER or -ENOMEM are propagated.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 Documentation/driver-api/phy/samsung-usb2.rst |  4 +++-
 drivers/phy/samsung/phy-samsung-usb2.c        | 15 +++++++++------
 drivers/phy/samsung/phy-samsung-usb2.h        |  1 +
 3 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/Documentation/driver-api/phy/samsung-usb2.rst b/Documentation/driver-api/phy/samsung-usb2.rst
index 533aa44..fa18302 100644
--- a/Documentation/driver-api/phy/samsung-usb2.rst
+++ b/Documentation/driver-api/phy/samsung-usb2.rst
@@ -46,6 +46,7 @@ struct samsung_usb2_phy_config::
 	const struct samsung_usb2_common_phy *phys;
 	int (*rate_to_clk)(unsigned long, u32 *);
 	unsigned int num_phys;
+	bool no_vbus;
 	bool has_mode_switch;
   };
 
@@ -56,7 +57,8 @@ is non-zero, the driver verifies that the reference clock matches that
 rate on power-up before enabling clocks and invoking rate_to_clk().
 
 The num_phys is the number of phys handled by the driver. `*phys` is an
-array that contains the configuration for each phy. The has_mode_switch
+array that contains the configuration for each phy. Set no_vbus for
+internal links (such as HSIC) that have no VBUS supply. The has_mode_switch
 property is a boolean flag that determines whether the SoC has USB host
 and device on a single pair of pins. If so, a special register has to
 be modified to change the internal routing of these pins between a USB
diff --git a/drivers/phy/samsung/phy-samsung-usb2.c b/drivers/phy/samsung/phy-samsung-usb2.c
index f786d9b..2a24a53 100644
--- a/drivers/phy/samsung/phy-samsung-usb2.c
+++ b/drivers/phy/samsung/phy-samsung-usb2.c
@@ -389,12 +389,15 @@ static int samsung_usb2_phy_probe(struct platform_device *pdev)
 			return ret;
 	}
 
-	drv->vbus = devm_regulator_get(dev, "vbus");
-	if (IS_ERR(drv->vbus)) {
-		ret = PTR_ERR(drv->vbus);
-		if (ret == -EPROBE_DEFER)
-			return ret;
-		drv->vbus = NULL;
+	if (!cfg->no_vbus) {
+		drv->vbus = devm_regulator_get_optional(dev, "vbus");
+		if (IS_ERR(drv->vbus)) {
+			ret = PTR_ERR(drv->vbus);
+			if (ret != -ENODEV)
+				return dev_err_probe(dev, ret,
+						     "Failed to get vbus regulator\n");
+			drv->vbus = NULL;
+		}
 	}
 
 	for (i = 0; i < drv->cfg->num_phys; i++) {
diff --git a/drivers/phy/samsung/phy-samsung-usb2.h b/drivers/phy/samsung/phy-samsung-usb2.h
index 1cc0bdf..22086b9 100644
--- a/drivers/phy/samsung/phy-samsung-usb2.h
+++ b/drivers/phy/samsung/phy-samsung-usb2.h
@@ -71,6 +71,7 @@ struct samsung_usb2_phy_config {
 	const struct samsung_usb2_common_phy *phys;
 	int (*rate_to_clk)(unsigned long, u32 *);
 	unsigned int num_phys;
+	bool no_vbus;
 	bool has_mode_switch;
 	bool has_refclk_sel;
 };

-- 
2.98.0


