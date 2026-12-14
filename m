Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252864;
	b=GBb+6lpuCEpBtEfOEOErjOLHNnTMesjAD4JyrsLPbKIwwwebnQfeSM45gnCDiLviJgvu
	 sS61GWXKY/YKm7pq8xFWKmoQ4ZMmDsGDEbhdzaBV2/YdYk0MMhCQ/iqnntWLbZ8BNhZ2y
	 tU5uHubyL0Hwmx1CDw9oZMzxHEvGEk6ko3Hyk9LAiwvJ1y6p6SI2yop6Uc0FZaLlzD7EF
	 ZexbkKHRACuo+A9YfA1EoLPHOUno4id6KMg6o+sbZTarpKykd7GRgyde/nkYF+FoCrKvT
	 0MSuz/UZBhG24ddlx3l1RLusxnxU3WE0AHimegZMhbDN+LuaAOgye9gTRQfivylCZIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=t+OyuJ67LIEyq2Q2oXhaPmz3qyWMKxwhnpMCPB8d4Gk=;
	b=gAbIgW6RXbEYchUVgeiz8/BVIhQbhWLbDC7jf6UucwxMH+LZwmDXeQN565ZKFSPhTmTh
	 piCbmFRMMwhWZ44PlMjzaBwCoCvu0ySofCLpfwBBbAJp2fqeHvQoBpLQ12qMjX6+YaLp6
	 CU/hwdMZCxXtoda71X88qUQ2e4ZJ2IURDgfIPz6blwrf5gMa3c4g9EkbA29rXkYvrFrVD
	 HWaWxv4sqg9rpE7ZPNIVtrHwI8g/USe/iNlt1uFSm2r6OzB0Q9x4AHmoLXzlzylwwTvsv
	 qVP3tPcCqDm48DRbuTu4+v0Cd8mPJAW2dfmKE7MIcbCzFxZZFN3cIes4SiqZyNZfc2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TyIO6eKe;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C678D606A68A
	for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 12:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C678D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TyIO6eKe
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso1497007b3a.1
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 04:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252863; x=1797857663; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t+OyuJ67LIEyq2Q2oXhaPmz3qyWMKxwhnpMCPB8d4Gk=;
        b=TyIO6eKebShjk89djoscT0y4v4RTkG1ujBQtX8OWLtiuyCppHM0+mKJxRDKlhF55go
         NcAW5sUDmXW0Mp6mWAi3lMsD09Rey3Kz+7kTF2TWEXQHONLzE0oUOo3VEnrJrhjUdm2Y
         5D3XwutQA3eR1ibG0NPs7X5xVPITgsLml/a2Pe/+7wapARrl5koOH9jWpq3qo2MIvXY1
         +dcs/HZAN9zy2zEVtEj7gNA0yedTTC8ln7s3UzlpWVzHOg+K0psdYF5xinWlJxzc2NIn
         mQ0QSmhiPr3hoLSeo2fuCth57xROscMTfhJHKtiIx5THkfp05Hgi59xEvg2CpId+87gF
         tS+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252863; x=1797857663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t+OyuJ67LIEyq2Q2oXhaPmz3qyWMKxwhnpMCPB8d4Gk=;
        b=sQirTizNP0VM83kG0xc0YPD6EM4B445rJ9HkQNUEjljfIq49la36fzRxh7o9/U/F6i
         l5pt9Gn10BbVQUPYL7BR+Oi8PsfY25ixrKJXaONGjbaTTlt7qPyh1wFD+rWx/Ogf1Zsg
         WfIBI/vk8y3KZfrAFuMi2ZiOPEMQE4KdnZUCt/hDdJnaTGasDcLH4pjy6hyERc3wudJX
         W+U36hDrEk9U1j5NNKwfN9GGm8siL3/nPNQfN9ZBijk2kOlCIxJnDXn4uzeUDcQO8gxQ
         v8tvcXWZkv17q28JzTQG2mV+YPix4if58dYmim/9JXo8ugbsk4q1bzGcpgxLMm4SEREQ
         vdAw==
X-Forwarded-Encrypted: i=1; AL+hErEXBz+59oWFBwtNYA7y2NU/BkGuahlTRVFqOIqz3C5tueMes9D2KNLqWNH9H+GY/Qq3dPHsf49tpe4ywxLJnuqRWA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE1zVRPdE4VkbzIWKlclxlFQ+/7KwBhFjxEwKJEQeiLOriYGi3P
	cRAc37yWNCpqLlvK/AYxSOt6poNunGfIo97QBYudJpLuABinTMqE7DVh
X-Gm-Gg: AZFdTZctAwm26+VcUGhFzljENvajgTqz5j9AgUklP2H1B+Si9hwFmaprz04yllSIcic
	WJk7M7PlyJEsyQBaChRrRcj24j+Ey7KS9d5Dh741LF+MseXbYecX59QexVCVJdJan+igbNha+Bv
	KyvkKtCehcREBZkQRXtQiMiUeBFbzqRCMXeUATX50ABulpiBFuJM9Za7/OdkLBP0wpHrUjVV0Hq
	m0dqX8Tm/RsGSxD5YkW85kB6iP4zMCPqjwzmb3zHsf9bbgYJtBhuETV8QHUITbm33NHO5J2J3cu
	zoTscc98joQfzrzx6Aart11WSf6hVjRASByTT3Ro2VqeHXNR0SEL5pJVrEJyxrAcoPphjx6fbZa
	C49pb1efLwScXpavVD3y3ZKXtLJ7kxh+8ihQ3hqkmKH5PwBBZE1pp8QXFq+YggWaWseHKnzzwtX
	V74xobu3oELBlfLPhzXBJzscNSGZ5WBS/A4xpDVg57Jj7lxde/5UDBl7tJKoETMPcU9GBetN/Q6
	QK6cl1mIOAjDnUoHFT24Yw3CLVwvH1A0y5F3vIwqPSmlXfHzFzgMrEGTJ56fC+jRvkVXQs981gl
	QeIfNdPoA4vUFvnJZdXM3PFaoL0=
X-Received: by 2002:a05:6a00:3319:b0:8e1:1eeb:fe94 with SMTP id d2e1a72fcca58-8e944d238cbmr4051885b3a.7.1797252863111;
        Mon, 14 Dec 2026 04:54:23 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e5adsm3555794b3a.26.2026.12.14.04.54.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:22 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 21:54:10 +0900
Subject: [PATCH 1/3] phy: samsung-ufs: Unwind failed PHY power-on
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-samsung-ufs-phy-v1-1-2a61ef0a9cf8@gmail.com>
References: <20261214-samsung-ufs-phy-v1-0-2a61ef0a9cf8@gmail.com>
In-Reply-To: <20261214-samsung-ufs-phy-v1-0-2a61ef0a9cf8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-phy@lists.infradead.org, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0

The driver deasserts isolation before enabling the PHY clocks. If clock
enable fails, the PHY stays out of isolation. If initial calibration
fails, the clocks also stay enabled. The PHY core takes a power
reference only on success, so no matching power-off will undo either
operation.

Restore isolation on both error paths and disable the clocks if
calibration fails after they have been enabled.

Fixes: 4e123efa4567 ("phy: samsung-ufs: ufs: change phy on/off control")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/phy/samsung/phy-samsung-ufs.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/phy-samsung-ufs.c
index ee665f26c236..98cc0b8a65ec 100644
--- a/drivers/phy/samsung/phy-samsung-ufs.c
+++ b/drivers/phy/samsung/phy-samsung-ufs.c
@@ -181,15 +181,22 @@ static int samsung_ufs_phy_power_on(struct phy *phy)
 	ret = clk_bulk_prepare_enable(ss_phy->drvdata->num_clks, ss_phy->clks);
 	if (ret) {
 		dev_err(ss_phy->dev, "failed to enable ufs phy clocks\n");
-		return ret;
+		goto isolate;
 	}
 
 	if (ss_phy->ufs_phy_state == CFG_PRE_INIT) {
 		ret = samsung_ufs_phy_calibrate(phy);
-		if (ret)
+		if (ret) {
 			dev_err(ss_phy->dev, "ufs phy calibration failed\n");
+			clk_bulk_disable_unprepare(ss_phy->drvdata->num_clks, ss_phy->clks);
+			goto isolate;
+		}
 	}
 
+	return 0;
+
+isolate:
+	samsung_ufs_phy_ctrl_isol(ss_phy, true);
 	return ret;
 }
 

-- 
2.43.0

