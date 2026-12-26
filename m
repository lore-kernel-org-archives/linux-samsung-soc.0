Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273747;
	b=sH+K/hSR0s9GiX4I3GCV1QIMANyyJoTNxMMHO6x80iVeLFrbmF7YmNwNobUx+k2xZg8X
	 51a43TwUAm+3n1d9suso2qa0PLr+YP6lDKnlt6f300CE5ybdCu3tJedK+wzrfWvrFFhPz
	 uL8AmB4qWY6L5NilJYrlOXE/TWHERaXjUqI7eIXHQlHLgHJoZaChsfSgYYydETsUSKpNI
	 qmkpkulMPtw5ORQuukCksTv7yyu65g9L5x56copessugT2R8zfe569yvl+mh8gdlZKIqB
	 HYdBRY40TuDbN/X8uAbfpjSFIr4GSJaMn/I7ZQQdez3vzdWNxH29HZOTUdMRlIJSffA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mFTZsZQFT9uOLGO0IbaPFXA/ai5wWfGBghWISJYshh8=;
	b=kR40KksQBvhyg982YTNNbfSq77svDKah+GCyTVRPk8yKDnRvskvUvLJlxbHaTem3QLxx
	 vAxsY83+HotCXy0QFyDliJ7fYqIA582vobneEx4MAV4m9IUSMKkL68Walgs7DdlCKhXaO
	 ey0gMtZRr/NobezVEkhVKQMa8sygOT5pDpqtErzia6oM+fHV/xQvI+E+Z7FL/h92mkRXF
	 5upbkqI49JW9f0ylyyJ996xcG4ehKsJqUtYmeP/XG3FI5KqD2xmAAHkREOMofUU7patpo
	 qgqznb/VJnbCEhCqJymIFqHAwQUlsL9vo3d/vUxHlpumoLY1p09fRE/+O8BKzbXe3Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=viuRuP80;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820FE606A683
	for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 08:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 820FE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=viuRuP80
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso4315762a12.1
        for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 00:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273746; x=1798878546; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mFTZsZQFT9uOLGO0IbaPFXA/ai5wWfGBghWISJYshh8=;
        b=viuRuP80j9DyNydlYaujR/2VjWzM61O1R2Djr2M2we+0jwr4NN8oTLWkotKWUjzeVP
         C/c2PcYyxrw8LiQUajTYSg/EOOiTeAxObataJqw9crtoItzJ1gq2QGym7aurUFIjjWx1
         BWDsEl+AnTKTT7/Fj/E/E3HkZcrQ63uwYScA0AEmRS9H67Rr2UIxNB9Y9S0YIPs4gU8l
         3EwrwdJJHRUe8jROGXQ2fuS8qQXwEPYSCq5hrX1xQTKifYP5JObIpzx/9J1ZluNYsEh/
         Ks1myOug4kmHmGGXmbl5AL1zwNfmaj8fi7aUP0Mv6sHkQqCqmey+uBMv6zMDGeclv6sz
         aexw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273746; x=1798878546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFTZsZQFT9uOLGO0IbaPFXA/ai5wWfGBghWISJYshh8=;
        b=K/RwurCCU1tWdmZQ5p4I0HL/Kc2+FqeWLUUqLf+pcVhY1gMonvgnP9W53GHBRxtF4h
         31tYciI8GJFuTMy1ijX8oBPP8t7MIUfWuIHqJaBvP8QGPb/Dt3N3O1AHbFUxrO59/idx
         Ie2V5ePuidgqdEx4UCrJpFWpieKc6RHFpsY1CHE7rSn41zKzqVAzYmzvUx5H6ylOjwSV
         gGqUwL9LvJuUQGro99chlQZc2wYzH7YYe+rq9OwxWGCAhahno7ykyzqONrnaVFEqT9iD
         H7AS7oVoJe1TnLiX6rtgbfPggE9VxUeq3fU4gG/srdMc0l3Cy+jOu1UiMLxt5/h40bD7
         PlIg==
X-Forwarded-Encrypted: i=1; AL+hErE0ubMKBtyAIhn+vtEe8Eqm4lfflqcjn/hTnSDVH7B0RP7JAL99kYuEQQzmOLlwNc/C/cG4KmHJkr/8M1b1q6jf2g==@vger.kernel.org
X-Gm-Message-State: AB4q+uExtPIBpJeaTPnoSVMYCCCrczz8teFrJalfpFmtrgHx+RCefvrh
	2rULEDZ4eSMegdhjCw2nHiBcQE+M4ALR9CLtQjgROv8zEPIbDu/r0w9sC1aC6C5jYBs=
X-Gm-Gg: AZFdTZfMoaG8kr7e1rQbfa/YRVpN2GNku6C34qHfL6Fafh5c9uJ89bDoNGPBEwmmos0
	A2mv3uOmDkvGSBy8/o3Bc3cU0fOQULVPUFNQms/52yQUgqcW9q1PFcM/3ljhe9rGh9ssWoXk8UN
	6fq8ooBzIcpQmy+lD9fxwa4RjkV3FyTRwrmhYx+b2T5D+Ba9NqcNKEZLT03vjhqc5mHrokTmNFB
	o4EA48u2UMmufMpDOstgitQ/x3BdpF+XNUsVHqBjDHpM/8VK+IYise6SY3AvBTYFfmrCIhWRSAL
	NBHhD2uEnEuahwnvqdsu0SsfMOJ41PvtPJIOMSTXGVBXH1IT00szBv7kvuXdtq7jIF9J7rLzaIM
	sT3/S/xEuqUbjrtZNuod2ysI2wMn624oB1V7vuk1P6JcC0WATv0H30Fgn2pnb35pExW+dAL5xZQ
	4J1lml9G3ydvSgWuu/sGfY1NfyFcBrrKgRyWYS7EftDZDUJqwcND43pnG3B6XLCTKXoBtlv62za
	/nzcKy8vqnNp/M1Ajhy+yVwbJL46JmTXSUv+/+pFn0H2tF596/61pfnesvGEL6ZMgaoskUvDr42
	eXVOQSV4loveiHj/c4SA6FKo/qsbpvHzHNvzJSIXvbPiMbf3BnoRFsbw6hZuG3BFuBmySuzKXtZ
	GZPtwcmEthXULUFPpGkbVG+kc7hHeh4QEkf/re8otZGijvQcrCPtKgfcEHA8R
X-Received: by 2002:a05:6402:42d1:b0:6d1:9179:d51d with SMTP id 4fb4d7f45d1cf-6d2ffda36e6mr7012781a12.35.1798273745913;
        Sat, 26 Dec 2026 00:29:05 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:05 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:56 +0000
Subject: [PATCH v9 3/9] pmdomain: samsung: don't hard-code offset for
 registers to 0 and 4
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
Message-Id: <20261226-gs101-pd-v9-3-82aed26e3e52@linaro.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
In-Reply-To: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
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
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

On platforms such as Google GS101, direct MMIO register access to the
PMU registers does not necessarily work (writes require Arm SMCCC calls)
and access must happen via a regmap created by the PMU driver instead.

When such a regmap is used, it covers the complete PMU memory region
rather than an individual power domain, so the configuration and status
register offsets must include the power domain's base offset instead of
hard-coding 0 and 4.

Store the configuration and status register offsets in struct
exynos_pm_domain.

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 6b2d6bee30a9..dabab5c9d461 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -34,6 +34,8 @@ struct exynos_pm_domain {
 	struct regmap *regmap;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
+	u32 configuration_reg;
+	u32 status_reg;
 };
 
 static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
@@ -45,7 +47,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	pd = container_of(domain, struct exynos_pm_domain, pd);
 
 	pwr = power_on ? pd->local_pwr_cfg : 0;
-	err = regmap_write(pd->regmap, 0, pwr);
+	err = regmap_write(pd->regmap, pd->configuration_reg, pwr);
 	if (err) {
 		pr_err("Regmap write for power domain %s %sable failed: %d\n",
 		       domain->name, power_on ? "en" : "dis", err);
@@ -64,7 +66,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	while (true) {
 		unsigned int val;
 
-		err = regmap_read(pd->regmap, 0x4, &val);
+		err = regmap_read(pd->regmap, pd->status_reg, &val);
 		if (err || (val & pd->local_pwr_cfg) == pwr)
 			break;
 
@@ -188,6 +190,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;
 	pd->local_pwr_cfg = pm_domain_cfg->local_pwr_cfg;
+	pd->configuration_reg += 0;
+	pd->status_reg += 4;
 
 	/*
 	 * Some Samsung platforms with bootloaders turning on the splash-screen
@@ -198,7 +202,7 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	    of_device_is_compatible(np, "samsung,exynos4210-pd"))
 		exynos_pd_power_off(&pd->pd);
 
-	ret = regmap_read(pd->regmap, 0x4, &val);
+	ret = regmap_read(pd->regmap, pd->status_reg, &val);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to read status\n");
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

