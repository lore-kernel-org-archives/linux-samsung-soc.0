Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627571;
	b=JZxsKFR7DGkKBKN7kE35STfvN1RxFZNu3lHji5d1WtWJBt1smdYJd/JY4pmtI1/jn2uc
	 LXpRp73N37PTO3v7BQi7WOQKidwoC8ZiUUpjghkuXKV27JDFT5l2FKf//yYfN2FtMgObZ
	 iIh9tZe8l/k0Ab/hoorLaHvBDK8NGo99jxSIWCvjb9e9PowwuUNtWQaNGMcCAFcVRJ0aQ
	 xDjUDlYGFHaINwaaMiQnZkBOlo3zR1iF/0n9P3MCzvvtU1v9FsJrQWkaznXSACA+PNADn
	 IjOwSpRcQZ61d0P2E+61m8mH2tGgqU51MYUdSI3c5ywv0ZRwX2pTN1UE1r3ZVEUvXHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=08SugUvCRrOe23YFHhgn416rJQ394Xc+B8b//cPTBf8=;
	b=itJbjAqOg6mjOwEa6EsDVfoYpa5SEzAIfZwzyKw68KOBUPq5IRuXJOK5beuuXJIF3Ge7
	 0xmo8FQ+Kbcw//K0iCgl5s2kN+4a4UZBAWd2IVZqdSoylIUo330GyeRJxClBR5/tSLQTy
	 WQRunOsGxAuwpVafdljhmf2d9dIsGNXe43CwJP1DgDxfzO6vHsUIuC9zBCRpbvWVDN47v
	 ol1dNSCddTKairurWw8Yv0+ZICUj2kbY/x7q1U7HoAnc0mft2GAkTelw7PES5kDL24syg
	 cwO9LD2GBwVck114uS8U+Epmy7dCjKT46Lq65IxE4PnT/e1BANWWZ6IPJVRkaer7JXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VO3QqWyf;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2B4606A687
	for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 10:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2B4606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VO3QqWyf
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d353b3a710so7796739a12.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 02:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627570; x=1799232370; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=08SugUvCRrOe23YFHhgn416rJQ394Xc+B8b//cPTBf8=;
        b=VO3QqWyfkeuYrhwE/JPx/tLpw0bexF9HEacsKxqM7Mwn8J8nnzKfxXcFds8EKmJ4HP
         YoghHAU9V0DFRVqi0eXpohk6btTJvYTRFz3DW/+yTw81T02rzF4YwcQZWEdFRd4dOlhK
         9LuSO9raGiyJ+HyLQjpzBdN0XJQKWsQqINwxAtc7HtNfBMC7xXTHkfiNnx9y0eMAcS/d
         GBG99anTLPSQVCJYJb3zMdo3U2ZRRDcN1EAhKS9nPiHnQGBITLHN+giTA0nTcmxnkXoQ
         eykmann5Bg5FybPsOUitEhtoUjtsrl5HFit61RpNioVy2CfwG8zOZGmcUWSJ9lRo44kL
         r/3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627570; x=1799232370;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=08SugUvCRrOe23YFHhgn416rJQ394Xc+B8b//cPTBf8=;
        b=ptyIoGiqJdzb2UHrSFkvgng8gQ1BikjdxQBHVIFv0J5BoKfimId8prCpVCVG+yEUk0
         k5t4fY9q2qW2gwJwvCNfevgDDgAkZwEpPnwPb9MXAUuuvnYupAwTfeiExAvNQsoPwoOs
         oxiJI4BNEjtkq5uedfNLkf6ZIPnctFA2P629517T4MX55ZGpSsbbSNz0FaKZtWiJbEYg
         efDXdxgNNrHCnYbIsn/MS6dt7a/NoKaMhh31lx9SK+2GUQw4s0kOc8HVSedPW71gcOf4
         fKaZcTVU9nw5yjf0ccrDukq7SEcaaV18c5sn8AR9zmKqHz0pAP7doSINZjSUOZZUqqH3
         dAMg==
X-Forwarded-Encrypted: i=1; AL+hErFg+UbtWNApBhztcK/o6CweFcRrJPYaVA6KuPwvFo+uDjqXhsjlvrL9cj8uG+qj1HPA2YHETjc6f6ypNmb59ZWb+A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEHaHBL+EkEiSQ+ldlR96ihwOfA26x0Qm0YTip8+vLFNUALmrj/
	+lepdHOKrqNPXBLlfv1oezu9YPhmAshgtHGOeT0Su+JuBC6S0MHXQ7D+1QeF/bcY6ESpV3J1Tdi
	W3/Tg2qc=
X-Gm-Gg: AZFdTZdolf3qrI3/0UzrDwGqhOnSQG5pOxwxpFR0a8AMbt9PbbqP7c6vcaC6xrQ+GR7
	cnI2l0KVzd5AZR6mreWP48NZ0dP5Zphmkn364KNT1McD47XxI3Q/IXrxCPfFhO4wYUM3L1JmRbG
	mPzzsMGDifZLlHvFfjGZk8SzGWo7XO2nmUKsRPGsJS5QnivGpMtjrlaoKOpxSIqhUsh9R7WjWsP
	WGtBzA95HECnyDY6+kjUlF8zchzVA2HXtNwF76k8UWtmzJk3zYrJxkAD+SAnBAvGKbxESACj0wk
	6BCu8zeO7qxrWdt5lCwI9z/4fMItLs3jVrSK1PHtY6iCScCniED0KJfQ3L9xOCAGfnVyWvuLHA6
	eZdCtX4+juxACvI80fb5GcZX5Ct7WQqsvMZfc7aNbiRzIxT5tTuOU8Zx1cpnvcVEvMJF8uqiMaG
	P68oL5tGMrUl67JwKFc4cFOYZgvHgyJTMK4Dtf23qvHWF3FAjX0d1+nj54+AV7W3YwhiDs5GnZ6
	FK1RArZMRzdIz3avb/VH9Uv5o2rbYCFBwA1PM8p+7twb4TtrXc6rvXl2VXa7lqOIUG5bxbcKohs
	44wIT0YeAjK3jQi+j4sUu6+YYj/CDCRSSPPjLOlZaqr0c28qfMB3S7fLKBrQEFAiZ2Rhx1qVlE1
	UmoarsdBBl2F41c37W2RLiAB4Lrx7vcBQVibNHIs=
X-Received: by 2002:a05:6402:3512:b0:6d4:41b0:f6f2 with SMTP id 4fb4d7f45d1cf-6d441b0ff64mr11170161a12.43.1798627569745;
        Wed, 30 Dec 2026 02:46:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:05 +0000
Subject: [PATCH v10 4/9] pmdomain: samsung: don't hard-code offset for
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
Message-Id: <20261230-gs101-pd-v10-4-634993bf6c3e@linaro.org>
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 8aedbf0d300b..1487f3021b86 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -35,6 +35,8 @@ struct exynos_pm_domain {
 	struct device *dev;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
+	u32 configuration_reg;
+	u32 status_reg;
 };
 
 static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
@@ -46,7 +48,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	pd = container_of(domain, struct exynos_pm_domain, pd);
 
 	pwr = power_on ? pd->local_pwr_cfg : 0;
-	err = regmap_write(pd->regmap, 0, pwr);
+	err = regmap_write(pd->regmap, pd->configuration_reg, pwr);
 	if (err) {
 		dev_err(pd->dev,
 			"Regmap write for power domain %s %sable failed: %d\n",
@@ -66,7 +68,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	while (true) {
 		unsigned int val;
 
-		err = regmap_read(pd->regmap, 0x4, &val);
+		err = regmap_read(pd->regmap, pd->status_reg, &val);
 		if (err || (val & pd->local_pwr_cfg) == pwr)
 			break;
 
@@ -192,6 +194,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;
 	pd->local_pwr_cfg = pm_domain_cfg->local_pwr_cfg;
+	pd->configuration_reg += 0;
+	pd->status_reg += 4;
 
 	/*
 	 * Some Samsung platforms with bootloaders turning on the splash-screen
@@ -202,7 +206,7 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	    of_device_is_compatible(np, "samsung,exynos4210-pd"))
 		exynos_pd_power_off(&pd->pd);
 
-	ret = regmap_read(pd->regmap, 0x4, &val);
+	ret = regmap_read(pd->regmap, pd->status_reg, &val);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to read status\n");
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

