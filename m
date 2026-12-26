Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273752;
	b=f39mZVvMlxSyqqn7UZviizHa5YOphb91Bk0vF345D/QgSb4I3f73+Z+7Xr+gVwvw6uxg
	 X4hhfJ/mjbFt5age7GUKM7fDkEeEbFlvmZjMtj5V+pcXrWzQwrrqmAosZ2PuM95E1XoNT
	 EOxOf5yfkwl3GEdQXMUwqZrz0I1sFv1bV9Mem0dm1Ght5W/zCikXmWhzfZM7KuyZ22d0O
	 CEyh+tH/dU+CiOaxI3hvrf7V7J+mPZgJLgBzLPuMMaqsJjp+PPcLged/4wKYNwzSlAV83
	 Gvz2fQ6EXQCBIgTP2QHM0ORszTg163QAhmaJBm3sPCe9V5j9QVH3OfxvNPT5lWq8sng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tqm6dfbWGILT8UPbOYW8Dl0mfrNimkpu19jk62rhi48=;
	b=Ymted5nd4fRf8pNVPZQMaiwqFYdENjn45ZpPlCoIwCPrhuc4LhAKl4FiMNjC1OugFVcu
	 kStx/wi9W8ZgAQn6jc36VtCj40WMIonCRSjGjgnALgiKEnGAwrhdJzP2jX5Le0rBjpilP
	 SiLOgmgOeIXUlveaAp5JGxF9NQ/cPML0znIbimn4MwZGrIhkpRt4m6tQOcfXMQkpG3FcD
	 Ou1lvIE4/rUbZ8bTQ+eq5Y/cnqla1vSwVdBFw3g7KfymU8fUjIYucApZU4T7mERMRxpIT
	 h33NcA74+aPuGRaq7QkJwSf+yRPjn3H6sM0cQYEGWYWtv53b3D+ZF1zf6+kAa3CMAuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uIByi+ge;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADFB606A33A
	for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 08:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ADFB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uIByi+ge
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so5515201a12.2
        for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 00:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273750; x=1798878550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tqm6dfbWGILT8UPbOYW8Dl0mfrNimkpu19jk62rhi48=;
        b=uIByi+geWIooapXbJwTK2hIk0ve+8LfLghbdLN3k4JGauLslD93bNSPwvj0bTgBoap
         QTyP1Qew8KTj3vsdnGJG8vq7i0KmZ3H/ZeVi1qct44VY9iiB62dcjt0oltnFlNeuGrBb
         zKmr3vPW0n+T/8P/SAq3fVP40VEufAHcmuMFIMVv8W5OfDwrb84s4cKseYHyHDOVrvwP
         cZ4LvhkfzaMOYK85vbrOV8nGrQ/msXiOwcYHOEaLzURuq8lS4Lm8Ec4NlI0MCjc6Jegy
         lRHftPHgkZ9Bk7XSjvaPOGiT+yWlSrXXXXriGlySZx62OyxYsVR0bwIgs96xa9eQRXEN
         Zamg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273750; x=1798878550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tqm6dfbWGILT8UPbOYW8Dl0mfrNimkpu19jk62rhi48=;
        b=2jEnzyjpSGz3a60t82RNF+dAT02Fq9kmAqYgJ/OPmYDHREU7NdL6iaO2b7xCAfBJxr
         +nClFitlbP5P89B5uwOBEdrtlHc5aWT2NkWutmnqkeU26ox/VtW2tjyptlbvHmfbflmt
         RFm9wBkS2SO1Vf5f/kkWAk+hvzxfHjA7os0zBzx80vT0wOQKPUUrg8wFoGKvMIDsllj1
         Lzij4tIflbJwLnFtqPLldnSWK0JbcOhKoCZb6AElxV65QxLAI/ynwPOx3JnXUjbf7MCp
         CS9hzAJWVjRSR8J5yO8UdKqtkxmsNeEl76IZy8n1GSHS2qP4ClI7qTYSM/JbLZjdany8
         CwBQ==
X-Forwarded-Encrypted: i=1; AL+hErHKzCyGhmMdFK6EzeoUcOhTx/jYznJ9CaXDm7TlEETBqPi1r/aP3HjCA9tEy94tkcDSI4Kl9txmQoyVMDYKQzRIgQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEniDV73XGgEEGWDOA/8Hks713MmFDnIevxACWmvd/90BJszkZJ
	08KA7IrzGyArVy2laz2rAviOBHVi8i7ecukZkdy44eVLqh5D+94RLP8THCsLSPbOKaQ=
X-Gm-Gg: AZFdTZdFvsBSUKDjoRAueTaDDNj7AeeznwAfXAoSArKf2pqXV4TPiieoUWnkTBUC54K
	HevHzvW9tUDhmFPAZKdS5KuAgi0t3hQWsPlRMjSj/K0PJ9KQQKHWvzskq5+9OsCvm302G1S0k79
	LdECiNad9mrGRjEMEZINaEGblDk/QI98ADoUPiCq2M7c/VWDCuVqfIaInQRs8D436puxVeq6IVY
	oQuQMRQIiRABfgin3JOC3pCK6ad9TQtqkT7WuEW/TY49gvxWyYzj5ju7lEp19wDjmwrfCKl3vdp
	RTScjYAfa6GqJOJsay3gS5CyfY6hMofoDc3WLyMTSkxeJbzNSOc6HYVavmfhm63+SnR5StffSbm
	oNPkOmNT9ulwQjVpgujN+d5ZGDfMh38N14vnu1btK/23tPc1ETlYZulKmojuKn4+pN+HTVeVMq9
	aRA/FHyDczAJ3vf9jMishq4aX5p+qxkvDBbpNAk0RvMSAl+d9k+zIgOM+JrSKBYnfRYtS8dCOe0
	8WJn+8Spk6SQtmoi4+g4eC78voI9N6Qmu+mcxNFX4dEvvOcCV9wKrluDUK9XMV+93WGwb8jwB2d
	0rbqKzAkYzFDkZqxEpzJa9IdPuuplHTFpe4bh4avrunqrTt4MZ74lwLZFuv7Z2G0JQ8p2voGF8L
	xUds1oQhtK6G9EhCppSJ04sQ5CPkGgctp/+6mrag=
X-Received: by 2002:a05:6402:4287:b0:6cc:db97:4d9b with SMTP id 4fb4d7f45d1cf-6d30055976fmr7747928a12.43.1798273750005;
        Sat, 26 Dec 2026 00:29:10 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:59 +0000
Subject: [PATCH v9 6/9] pmdomain: samsung: allow obtaining regmap from
 parent PMU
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
Message-Id: <20261226-gs101-pd-v9-6-82aed26e3e52@linaro.org>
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
PMU registers does not necessarily work (writes require Arm SMCCC
calls) and access must happen via a regmap created by the PMU driver
instead.

Add a use_parent_regmap flag to the device match data and obtain the
regmap from the parent PMU node when set, computing the power domain's
register offset relative to the parent's IO resource, while keeping the
direct MMIO regmap path for existing SoCs. Select MFD_SYSCON so
syscon_node_to_regmap() is always available.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/Kconfig             |  1 +
 drivers/pmdomain/samsung/exynos-pm-domains.c | 45 ++++++++++++++++++++++++----
 2 files changed, 41 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/samsung/Kconfig b/drivers/pmdomain/samsung/Kconfig
index f7f21953ccae..fa22b1d8d5e0 100644
--- a/drivers/pmdomain/samsung/Kconfig
+++ b/drivers/pmdomain/samsung/Kconfig
@@ -4,6 +4,7 @@ if SOC_SAMSUNG
 config EXYNOS_PM_DOMAINS
 	bool "Exynos PM domains" if COMPILE_TEST
 	depends on (ARCH_EXYNOS && PM_GENERIC_DOMAINS) || COMPILE_TEST
+	select MFD_SYSCON
 	select REGMAP_MMIO
 
 endif
diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 7c0237aae31c..a0e42943624c 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -14,6 +14,7 @@
 #include <linux/io.h>
 #include <linux/ioport.h>
 #include <linux/limits.h>
+#include <linux/mfd/syscon.h>
 #include <linux/minmax.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -25,6 +26,7 @@
 struct exynos_pm_domain_config {
 	/* Value for LOCAL_PWR_CFG and STATUS fields for each domain */
 	u32 local_pwr_cfg;
+	bool use_parent_regmap;
 };
 
 /*
@@ -177,9 +179,13 @@ static int exynos_pd_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	/*
-	 * The resource typically points into the address space of the PMU.
+	 * The resource typically points into the address space of the PMU and
+	 * we have to consider two cases:
+	 *   1) some implementations require a custom regmap (from PMU parent)
+	 *   2) this driver might map the same addresses as the PMU driver
 	 * Therefore, avoid using devm_platform_get_and_ioremap_resource() and
-	 * instead use platform_get_resource() and devm_ioremap() to avoid
+	 * instead use platform_get_resource() here, and below for case 1) use
+	 * syscon_node_to_regmap() while for case 2) use devm_ioremap() to avoid
 	 * conflicts due to address space overlap.
 	 */
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -188,9 +194,38 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (resource_size(res) < 8)
 		return dev_err_probe(dev, -EINVAL, "IO resource too small\n");
 
-	pd->regmap = exynos_pd_init_regmap(dev, res);
-	if (IS_ERR(pd->regmap))
-		return PTR_ERR(pd->regmap);
+	if (pm_domain_cfg->use_parent_regmap) {
+		const struct resource *pres;
+
+		if (!dev->parent || !dev_is_platform(dev->parent) ||
+		    !dev->parent->of_node)
+			return dev_err_probe(dev, -ENODEV,
+					     "missing parent device\n");
+
+		pres = platform_get_resource(to_platform_device(dev->parent),
+					     IORESOURCE_MEM, 0);
+		if (!pres)
+			return dev_err_probe(dev, -ENXIO,
+					     "missing parent IO resources\n");
+		if (!resource_contains(pres, res))
+			return dev_err_probe(dev, -EINVAL,
+					     "resource not within parent\n");
+		if (res->start - pres->start > U32_MAX - 4)
+			return dev_err_probe(dev, -EINVAL,
+					     "resource offset out of range\n");
+
+		pd->regmap = syscon_node_to_regmap(dev->parent->of_node);
+		if (IS_ERR(pd->regmap))
+			return dev_err_probe(dev, PTR_ERR(pd->regmap),
+					     "failed to acquire PMU regmap\n");
+
+		pd->configuration_reg = res->start - pres->start;
+		pd->status_reg = res->start - pres->start;
+	} else {
+		pd->regmap = exynos_pd_init_regmap(dev, res);
+		if (IS_ERR(pd->regmap))
+			return PTR_ERR(pd->regmap);
+	}
 
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;

-- 
2.98.0.rc2.307.g244b56dba8-goog

