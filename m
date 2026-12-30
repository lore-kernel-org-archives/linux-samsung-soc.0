Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627570;
	b=dZkaoirioLMqA2rirT307oYLuV8W0Rxbei2azSDmxu/83oBV2ih9zwx3+7mEjMHK0mjh
	 I8l0GGMuoItSZNL9OS47BoUExbrpvnFJtZd6GA7Gq+vbJ4+2NYVEMNIZQSBlJyyXXLewM
	 fbVM1NTAvNjLRUIJ2sLoKlL98cH7u44A9QykKDV6Pe/zUHC6i0+h75jJMNDMLxOfGHCtf
	 gSLiAwV5L3jlMf3qi7XAgkPPc5ykcl5trf92CKhlKDRpqhAxPZEHYzINvWNX8QsmF4ohK
	 dhUcUMdyTAL4nMtZR1oug8miREmdkHxUsF7Qfxl+6M9xMVpJGUIU7g+Y1D0SwuE7QTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=f0xm5G23iaQsQZJXTQmTQMumbnerrGAX6MRbUfOurJs=;
	b=bPbWn+bvbs7scXs1IvC6uE52VjZR9nc/WhBGOPSCKfdqqAVdY2XbWFlMCotS7chfRBPu
	 ihkXEF8ShbxUqd5ltgELtHiy10tGKxZ05PFhvLMLUpL1mUdmJmXZORwMdAxrsIh2SRPJk
	 K1pLgfR2J5TogYK4QYM5fusQTPF41c1VVuh1A8TkSpmyHznxHo2I210v8EaizHAEmAH6p
	 EGoTsQLr2SHvuCh89TskWUwoTZlh118HbmgmVGGQu7OtYC/6IxEbSboHT4ae/V9iXWfWM
	 kVkRRx+DBqOWpWl1X4WpvMc6IrGre9T+iZNPs8CtaIY6OSQRkOyl3ETi9PeBTQtp9Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y7cojcba;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35156606A335
	for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 10:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35156606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y7cojcba
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c56b64846dbso1268649666b.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 02:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627569; x=1799232369; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f0xm5G23iaQsQZJXTQmTQMumbnerrGAX6MRbUfOurJs=;
        b=Y7cojcbaqVYqZYbHdWUm9RuFzmJZuyF61jYPHtZorglt9ao/NJdOCQPLg12lwIOsZq
         HFKiO7/DwLobVxC7kKPsLZJAaTy5gjcRXt8j2DjOZWKj/2Z8QKCNJRVR2rslBFRWwmMV
         To1Fbm0ap/zUSaXZOc80dGrQwXtyqgc474uhIb2aXkWSnF2m1T4iVcQEX93SAmITVCDp
         b1aWK6jj8+JnDVqseoh24yL/fny/GvASFkTOFsOulzJGZNvfsA+MoDMyd2QgW47fm8i+
         iEIb472oodvLJdjnGieqZBjRHPTamoy7I9Fov79uQYO+Tu46kf//37dGHvhnL9fHdL5B
         YEmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627569; x=1799232369;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f0xm5G23iaQsQZJXTQmTQMumbnerrGAX6MRbUfOurJs=;
        b=WIMMP0q2PPydpB+zkrCV4nVZTgEkmViE07DOFu3El4tztHj8zN2xE2zQIJbX8RkFW4
         CCeDSP3rzcLz5vyjwYkfsvi0dwVlgIXYvLc+aBq7orbh2boCsJq4mMBwdCUXmOPbE7QZ
         ZpxYf9Hu5VvALxaRPblOgXgXOLpwrexnZdp93W2LlD0R0r26rxC+SgKF1v56uTvYXGcW
         3HKldkw2p/nanxLwoXKAu62ZRTCcT+CfiBLjRin4tTvcCvUEdoxnDqd+sM5UNCGB1kaU
         Fu/Ybbr2YfZd1hJk6Sq5DhfJTM/n7saD+gXdsJm5f0yS/2dbZw7NW64UuGYlq5RwMaLz
         icag==
X-Forwarded-Encrypted: i=1; AL+hErFYLEVazjrHMuR7kGQ/5vqszelS8WcXGt7QUKVkl3DXod8MhdAbVajekvq9Pf1z5E6/i6dpNgLBU8SFfZ8WYWLLxA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHKVBPlQ4m2atJcKLqWSEXNVP6ywsSDy7c6gYx7Dwx2bChfyKfJ
	ML+XUiLk2J9dtvFEChPr+vRBZB8AT5aPeNzwDZA4qUzrxgElOiS2WBbajC5ySJLNFLU=
X-Gm-Gg: AZFdTZffMzCFI5d7vA5+hLzQrP3FfZN9NMmS38NqqNs+EKtGN14/XjS4Zpx91Wuo6+L
	B48/9+qJfGhQ3+mlzrp+8Lt3kxowdQZJlb3tbgmBed/oR1d4W1J3jW+SaOn4XiZFmIdC0NNVRuW
	xOHdLhP88GH1rYduwz5D2zpzCjF10O/MI0zITJohuqJEEl7MdZjkLY5W5ptLSgLhUpVkw2c8NsZ
	5yrum7M7irR41q7NUfgEnsocni7Hxn2d0+vef06jcGj7WV/VpDKHFeRUwYHjgA38H8BWOl+5UD8
	oVJv4t+HOgYKUQqJE8a4WFCJ+gbd2lehGbG88nYyAk9MqyyH7JgLdgxipIN06Qg9lWA0G65OeHW
	1V0V2hcjFWmAVcxlxZrjjCUauf5/KEFcPQkdKvqOf0+6BBgC96dHlycC2bqmMINq0i+PuaI8gtf
	RPpLmxCHH9sQY3tou08ndVD6Jox5tpjnkU415OPDkjlZIOgPQl0XC6f7wbkICrq3teCVb+ggDyf
	W6+60VHHaX5R+QJQqri5QKZwN/dBqecClhHxvkLDDFeNe/XhPIbcoG98KPnPIN2NGllRfWQyYTU
	ItbeOA9ZMB2qpauTuYlmFVkaX7MkFtuaO53hgV7EJGyPJUbvxrCOv8iMbEoBWdqfLGbJqFU8JKH
	RLLiV9gq5Dta0+qoJX+I3kpMQpbCfLGGQIHphA8E=
X-Received: by 2002:a17:906:dc92:b0:c5a:95b1:8380 with SMTP id a640c23a62f3a-c5a95b18a39mr34825366b.25.1798627568761;
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:03 +0000
Subject: [PATCH v10 2/9] pmdomain: samsung: use dev_err() instead of
 pr_err()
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
Message-Id: <20261230-gs101-pd-v10-2-634993bf6c3e@linaro.org>
References: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
In-Reply-To: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2

dev_err() gives us more consistent error messages, which include the
device. Switch to using dev_err().

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 824ffc0b9c3c..5716835f4864 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -29,6 +29,7 @@ struct exynos_pm_domain_config {
  */
 struct exynos_pm_domain {
 	void __iomem *base;
+	struct device *dev;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
 };
@@ -52,7 +53,8 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	while ((readl_relaxed(base + 0x4) & pd->local_pwr_cfg) != pwr) {
 		if (!timeout) {
 			op = (power_on) ? "enable" : "disable";
-			pr_err("Power domain %s %s failed\n", domain->name, op);
+			dev_err(pd->dev, "Power domain %s %s failed\n",
+				domain->name, op);
 			return -ETIMEDOUT;
 		}
 		timeout--;
@@ -116,6 +118,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (!pd)
 		return -ENOMEM;
 
+	pd->dev = dev;
+
 	pd->pd.name = exynos_get_domain_name(dev, np);
 	if (!pd->pd.name)
 		return -ENOMEM;

-- 
2.98.0.rc2.307.g244b56dba8-goog

