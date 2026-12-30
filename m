Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627574;
	b=hMqjYCXINMWgHdwgDveah0AsyQVLGejwPBuAWmsoyWMSRqhgQ2k06EnsDAVuGRdmYqzZ
	 Zj3cmX6HduAzySAMLQ/FJgtK+UhNy+ElVOl3M3UCqrOIFVwyElrjDYPWjGqga9/UKO3Hl
	 fuCbKe2Wkax3/kRVBAU5uf1eRcTU4RUDKwGHnvpF2XW2idH1xJVfX8YzxYqJyOjjWrYx3
	 wTDr2TEXBrrQPYmQjecmBQicxV8zkkaC+A6WB9Ji/CP8WuCNp8kucwxQR0WlNsuopvkmT
	 cU6EnfYhCM4HSisHxdgaHPsgyi/oefiD8wWkGhAyn023BYShX/fAmhrUXphc5p/pyIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GL0fl8uJr9QPa0iFk13bHxcSDT8WOTx+W9M4sfj47AM=;
	b=rc/ZKhGKfPaH0mp+0xT+A5kGAlLuyJN3vfVVpEw1dQpkHgjOsFQRvizeunLBOZCH/Nwu
	 QleMz9GDtXLZGhoordp/6Kie3Ia6m3bBvwHCwNRcnVr9qELWKiFca0eN8JOfC6jslyJ02
	 owy89Oa11+qrYijh1GWz/KSSFQb9ERq2vIUxzaRtCMwTjTdgvRHLgG6dH9NLK7KFnyYFu
	 JBdHd94ERDOG4bdYC/Bd18fhYeLn+fdRJEM79SGC3q5g8dmmHWXdVYLxfwewOQQBFpgoF
	 r736EIbAUOH81vgPUNZWgXov0anjc0K4fEU4n3nEHiO1rIExO3oDm+MzKzxSZZULrpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fea6GR2x;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED63606A687
	for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 10:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EED63606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fea6GR2x
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso7522229a12.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 02:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627572; x=1799232372; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GL0fl8uJr9QPa0iFk13bHxcSDT8WOTx+W9M4sfj47AM=;
        b=fea6GR2xBxauaupdlDhl2nqOQ2K9Ifv2ilD5L50T/yrj4gq5Uo1zGBsNWQukxHw+GO
         ev/z50S8VLjVMD3SHX4Xn5MenPQnnHcAQ5MlGIIoRFndTK7L/mS2Jlxo6UmxU6WrpvpM
         5X6V6zX1GAJrgaib6QJNKl4sGKX/rz6EMAww5+wTGT1cmq9Uv8QRImyk1zjICh5lwm5o
         VyhPoKtDtbkPEsAh63O8bNi4Rj+P7h9ARqR665u3KKSCYS0iLB0+tYAspO64SQNvvIEE
         iI9PeBN0OF7/DHwKla/V2RQrGr4Nhj5t2VjvgRZ0gILdbZfIpKU0THymyArj1iwYqaKb
         t8fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627572; x=1799232372;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GL0fl8uJr9QPa0iFk13bHxcSDT8WOTx+W9M4sfj47AM=;
        b=mARG/yOijyYVCt+42FYmS/El4Jih0K3nNztRRGmxKz/SOGCib1KYkUsxgI7rczRkL+
         /W4KxX4AbSeKGZ+kEC2OiwSncJyPyvak1iiPCOIiRsUTESHfm5G0GcBcn0+ocZLEW1mh
         Z6jftasxFnVJbhjijtCVlHCGBiqBN8htxaGaopmvMSQmluzYpPsKAQAUQTsQLczs6Ob3
         LhEQgsq47yEs+27EZAjJZRL9kxNYR/s8e3oJiGOSBLF8QuCxWyBKeEh2PI16uD8nquwK
         Ntxad9VvMQPaIukQelRAiuS7z5e4hA9evbwyNED3yzw3dMZGUc3T/lpRIXX1BWK6Z4Wo
         7okg==
X-Forwarded-Encrypted: i=1; AL+hErGBehjghz34kMjUPvHXojUW7zPQDYOz4wS0GbTYhVagC6Wuh54wH3cX2Tiy6Yve7XVdS9bAbQgIxx8jcofiP3ykmQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHEXIZIGYJaa5IPsQuW0du2g1pq1Z20vs3onkqLjg2uYyF6k+il
	YNVeMq/iQhLmbXQHSJuP4oGhORuWP89ivF8QGAf8GUonlLBh4IFLUlXUXmo/gItzxlo=
X-Gm-Gg: AZFdTZcNSJqOFvQf32ENmfZ67h/g512puy2EQH4SA+ONSzYpawDTDQIa/t3tthJ+6WD
	kn+ImDFcYAFZ6JuaB/RShBXpSAiDChh/LIrxRqvHi/mAt5Dh8eiw95/d3tkasFH8IUjKp6xwlgo
	sAAWGTz/2abXp8fZWGJFFoqUnecQJ8cQJRNxFCk6aJ25g2PE6+QGWycRW7PvVdOC6huGTftpgKo
	/JnUVPT0iSBwOqtPpIuWqxM2r8P5EDjnqT3yphEl3qhEJjUYBRtpRDsmypGnq1CRM0ir/gklpC7
	mR/H5fUOH/dBm3k1/glm/CeeJ+tP6s2uG9CcCQQEu3PSZ/AfMHnEWT9tJfrVwDEZGP/YfB+Rh/T
	dZsKZamf8NwLjiE1TTmKWB6N4KKjQ57oXbr7BDe8Fi8JCYLXdEaprgTf0pMolls7sDQxDsT0w5m
	rDb/oE2GuelmlqIcAH8aUvA/VwamqfTQ3+558Cb7TOJYEy1z291IXKlz6+xhwSRlRRTJzum35xf
	UrLZA1f1g1N+ofHff4KcdSbLxDiZpG2SXg5PZOXTdrZ7NxShMs7N99fgXyywfaSdlAfx7ai3ztx
	Lz9p5NZvbT9oUHEQHUcyicokn1dBnV2lmX1tFydWsPjnEqylK8c5I9J+sabHAS0wMQuzV7iRgd9
	pYYEGyd5cIzC0FeGVa579DZlA5rKf2kVv8Ww7NWxI
X-Received: by 2002:a05:6402:1cc5:b0:6c5:4c04:3919 with SMTP id 4fb4d7f45d1cf-6d300559a30mr13992457a12.43.1798627572422;
        Wed, 30 Dec 2026 02:46:12 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:09 +0000
Subject: [PATCH v10 8/9] pmdomain: samsung: implement domain-supply
 regulator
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
Message-Id: <20261230-gs101-pd-v10-8-634993bf6c3e@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Some power domains on Exynos are fed by a regulator rail and need
regulator control during power domain transitions. On Google GS101,
HSI0 (USB) is one example of such a power domain.

Fetch the optional domain-supply regulator during probe and manage it
with standard reference-counted regulator_enable() and
regulator_disable() calls. Enable the supply before powering a domain
on, and disable it on power-on error rollback and after powering the
domain off.

On power-on rollback, release the supply even if restoring the domain
off fails, logging a warning, so a runtime PM retry does not add a
second enable.

System resume ignores ->power_on() errors and marks the domain on
anyway, so after such a failed rollback the next successful power-off
triggers one unbalanced regulator_disable() warning.

In exynos_pd_power_off(), leave the supply untouched if hardware already
reads off, avoiding unbalanced regulator_disable() calls after a failed
noirq resume.

Once hardware is powered off, log and ignore any regulator_disable()
error so genpd stays aligned with hardware instead of leaving the domain
marked on and skipping ->power_on() on the next resume. Both cases can
leave one enable behind, which keeps the rail on.

If a domain is already powered on at probe time, enable the supply
after parsing the DT access-controller resource and before issuing the
probe SMC. This keeps the regulator reference count balanced across
regulator_late_cleanup() and the first power-off without toggling the
rail on DT validation errors, and probe unwinds it on later failures.

On driver removal after pm_genpd_remove() succeeds, power off a
non-always-on domain whose genpd status is still GENPD_STATE_ON before
devm_regulator_release() calls regulator_put(), so the supply is
disabled cleanly without cutting the rail under a live block.

GENPD_FLAG_ALWAYS_ON domains, domains whose power-off fails, and
domains where pm_genpd_remove() fails leave the rail enabled on remove.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 93 +++++++++++++++++++++++++---
 1 file changed, 85 insertions(+), 8 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 2aa3ad6cb3fe..8fcabced3243 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -24,6 +24,7 @@
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 #include <linux/slab.h>
 
 #define EXYNOS_SMC_CMD_PREPARE_PD_ONOFF		0x82000410
@@ -46,6 +47,7 @@ struct exynos_pm_domain_config {
 struct exynos_pm_domain {
 	struct regmap *regmap;
 	struct device *dev;
+	struct regulator *supply;
 	struct generic_pm_domain pd;
 	struct of_phandle_args parent;
 	const struct exynos_pm_domain_config *cfg;
@@ -134,11 +136,41 @@ static int exynos_pd_set_power(struct exynos_pm_domain *pd, bool power_on)
 	return err;
 }
 
+static int exynos_pd_regulator_enable(struct exynos_pm_domain *pd)
+{
+	if (!pd->supply)
+		return 0;
+
+	return regulator_enable(pd->supply);
+}
+
+static void exynos_pd_regulator_disable(struct exynos_pm_domain *pd)
+{
+	int ret;
+
+	if (!pd->supply)
+		return;
+
+	ret = regulator_disable(pd->supply);
+	if (ret)
+		dev_warn(pd->dev,
+			 "failed to disable supply for power domain %s: %d\n",
+			 pd->pd.name, ret);
+}
+
 static int exynos_pd_power_on(struct generic_pm_domain *domain)
 {
 	struct exynos_pm_domain *pd = to_exynos_pd(domain);
 	int err;
 
+	err = exynos_pd_regulator_enable(pd);
+	if (err) {
+		dev_err(pd->dev,
+			"failed to enable supply for power domain %s: %d\n",
+			domain->name, err);
+		return err;
+	}
+
 	err = exynos_pd_set_power(pd, true);
 	if (err)
 		goto err_power_off;
@@ -154,7 +186,12 @@ static int exynos_pd_power_on(struct generic_pm_domain *domain)
 	return 0;
 
 err_power_off:
-	exynos_pd_set_power(pd, false);
+	if (exynos_pd_set_power(pd, false) && pd->supply)
+		dev_warn(pd->dev,
+			 "disabling supply for power domain %s after failed rollback\n",
+			 domain->name);
+	exynos_pd_regulator_disable(pd);
+
 	return err;
 }
 
@@ -173,9 +210,10 @@ static int exynos_pd_power_off(struct generic_pm_domain *domain)
 	}
 
 	/*
-	 * Skip the EL3 save SMC and power-off write if the domain is already
-	 * physically off (for example after a failed noirq resume or failed
-	 * rollback), as EL3 must not access an unpowered block.
+	 * Skip the EL3 save SMC, power-off write, and supply disable if the
+	 * domain is already physically off (for example after a failed noirq
+	 * resume or failed rollback). EL3 must not access an unpowered block,
+	 * and a failed power-on no longer holds domain-supply.
 	 */
 	if (!(val & pd->cfg->local_pwr_cfg))
 		return 0;
@@ -202,6 +240,14 @@ static int exynos_pd_power_off(struct generic_pm_domain *domain)
 		return err;
 	}
 
+	/*
+	 * The domain is powered off at this point, so log and ignore
+	 * regulator_disable() errors. Returning an error here would leave
+	 * genpd marking the domain on and cause it to skip ->power_on() on the
+	 * next resume.
+	 */
+	exynos_pd_regulator_disable(pd);
+
 	return 0;
 }
 
@@ -395,6 +441,15 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	pd->supply = devm_regulator_get_optional(dev, "domain");
+	if (IS_ERR(pd->supply)) {
+		if (PTR_ERR(pd->supply) != -ENODEV)
+			return dev_err_probe(dev, PTR_ERR(pd->supply),
+					     "failed to get domain supply\n");
+
+		pd->supply = NULL;
+	}
+
 	/*
 	 * Some Samsung platforms with bootloaders turning on the splash-screen
 	 * and handing it over to the kernel, requires the power-domains to be
@@ -409,17 +464,23 @@ static int exynos_pd_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "failed to read status\n");
 
 	on = val & pd->cfg->local_pwr_cfg;
-	if (on)
+	if (on) {
+		ret = exynos_pd_regulator_enable(pd);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to enable domain supply\n");
+
 		exynos_pd_probe_access_controller(pd);
+	}
 
 	ret = pm_genpd_init(&pd->pd, NULL, !on);
 	if (ret)
-		return ret;
+		goto disable_supply;
 
 	ret = of_genpd_add_provider_simple(np, &pd->pd);
 	if (ret) {
 		pm_genpd_remove(&pd->pd);
-		return ret;
+		goto disable_supply;
 	}
 
 	if (of_parse_phandle_with_args(np, "power-domains",
@@ -441,6 +502,11 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, pd);
 	pm_runtime_enable(dev);
 	return 0;
+
+disable_supply:
+	if (on)
+		exynos_pd_regulator_disable(pd);
+	return ret;
 }
 
 static void exynos_pd_remove(struct platform_device *pdev)
@@ -468,9 +534,20 @@ static void exynos_pd_remove(struct platform_device *pdev)
 	of_genpd_del_provider(np);
 
 	ret = pm_genpd_remove(&pd->pd);
-	if (ret)
+	if (ret) {
 		dev_err(dev, "failed to remove power domain %s: %d\n",
 			pd->pd.name, ret);
+		return;
+	}
+
+	/*
+	 * pm_genpd_remove() cancels power_off_work without powering the domain
+	 * off. Power off a non-always-on domain before dropping its supply so
+	 * the rail is not cut under a live block.
+	 */
+	if (pd->supply && pd->pd.status == GENPD_STATE_ON &&
+	    !(pd->pd.flags & GENPD_FLAG_ALWAYS_ON))
+		exynos_pd_power_off(&pd->pd);
 }
 
 static struct platform_driver exynos_pd_driver = {

-- 
2.98.0.rc2.307.g244b56dba8-goog

