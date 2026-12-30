Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627572;
	b=x8K/kZM9qEXP+RUl3//yGe498yZ5FNDYNWo9juZ5uttsiUuAlWDHh1MJ8c+HAdenDzMM
	 VsP7dvln20fhZaABAQatek1tH2etmbiyEa8lXJ8xjGfDXX1SOlMrW35XN1R0IYyLF8MTW
	 Cgl28MMA9VWt/bBd+OXec3Nq0Iqnqs8cj8gQ1A8vCULymIljCb5UQqF5Zy+RoQ5P6O97Y
	 kXaAWPCOFk1gvDm/BE494aRyNwgZbYujkcrwcXcmoRvdMC0vAjkKrcW4kUO/i9IdoS9qv
	 /pq/GOoXCqjKUipCJvYUWXHyPryTfw4ooyZScfVAyZGlehHwXRW2VHYcsjRB797JIrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cuPFajh4MOO3xwwOR+Cz4xXa3UFO9JaEWUgS+A2jzBE=;
	b=R+diW2a1U+KNqJS7u83t/ktv8fvAlcMOdLYowi5xWJU0Dwsf6Nt7gsnEtPCtcqy4wNlj
	 +0sDJUX6gy+0JQCS0qdRuH6n7lSNt6gDarjbbujw8s1WlkpokMO0R/c4c4O98GznYYSrA
	 hy7Hb9F6HEwxUitwJxHDV3g8bn0rwKJy7+THu+MsMrsTYqtmoT79twGrlpU0UmeNh7BZw
	 xp9SzOCBsLDGub/AtkFciU8Skpp4MJf+S/bhwx80d4xB6yEyImqqFkm5/jtIMSVfG3zMO
	 wyraeg7Gi2ioUa6rNiMKixHEVAn3XoNmrqVs8retLJ+WPmr8VW27TqQi6bSzVLfH7Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=im9GOTNn;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99C3606A682
	for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 10:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E99C3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=im9GOTNn
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so11247191a12.0
        for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 02:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627569; x=1799232369; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cuPFajh4MOO3xwwOR+Cz4xXa3UFO9JaEWUgS+A2jzBE=;
        b=im9GOTNn6OdOe0IIpk/w4EodzESQfJruP+FvUhx/jNK+Wrr0jOBO7zmIH2CdUQZDoC
         IB+EWRjshlXlByQjIoKcK6qK1kE5ud2odwVXv/4TQZUrrlpR5oE7z2hJPEDPUsuXe5Km
         Wqx7BC/W7xYomiSPXKuZRAy4p0MS0dC+4vn0mS1ldz24AEA4ZLukR+QrpEIQ2wcHfKgp
         JDvcGo9eJN9Gho7shCd8L9rHWTkVk4BtxdL3ospn+Mn0gcVlQYitG41zyG+38VjmhIW0
         k1zElMzindpicpanLHzY2MBBiPbL/yf9TmZ6PPYGFfz8/6bv+0lDoyxBIW3fQaxjuoOW
         ondw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627569; x=1799232369;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cuPFajh4MOO3xwwOR+Cz4xXa3UFO9JaEWUgS+A2jzBE=;
        b=OWxge3P58ITPHftBBJ4lOU6nc3HsGiz/THCwWM5hOncOqx/nZ0XAQN6rHkgK7eSsR0
         8rS9Kx+EHJf0WFa6u3uD0o5EtgvdiUrOKOrnQDPJjLkae6uz/9LuMusYxv0l52E6F77d
         A+7MFo1gRvIKS2ywDF40nLZ3JDa7Z5v7wqDAIi8DXo6/xK3WZJMoU06TKx8bPA3tOhiR
         lPj4ZdRY/GlwsL/WWLzJjh18JlHqzwPr/vJMvpYIo8nxn2KaWONh5e64lNNaxGjljy5k
         5eN6f5TP3r0NIc+jqRyCAjj7X1rNf+hTPb2I2NVqqJYCfzN6OWJCPotD6BTfqkTn9kk+
         UAaQ==
X-Forwarded-Encrypted: i=1; AL+hErG41qv83E1Gp9paUMJd42KG78zAqkZCthQyHVvANQ7G6ALK9c/6fvgPfLASd0BuhEuvdI/8Nuf2i3Z3eAJ0l5/+pA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGfn834X/asdrdM2/8ojMxKyb3HZHCEX9rkncq5+9WelBmy80PJ
	jGxOAgO87i/AO0iCJxUUSoM7KwsQ5qKP2ABjsIwIo8gPsZSfLb/5JRZ7/xsUBLzsxb4dp9DDFbe
	MyBDUhfA=
X-Gm-Gg: AZFdTZeDpCEA3A9ocKjOT9jAEkG9qERi6VmD6/8Pb69BLX21hdBOa+BR2B8NAaNpATH
	7htzxWTlEeKK0Gu64o4gtr7WS4lchtF2+WRjWikcBs9mCUbrEKa9AlIwG2OdySQNLGUlihYri4B
	R7umwKPZbfbMpz0yWvOHMD+pE4P6MRP8zFtwuEe6ScsfxF8ST9O7bJS4yVyA38SRbtULVHGEpgE
	Ow38rvYDRK9CsesABrLN6ByULktQ2HHKJA0qH8VAqu6z1YST44tWWuRNbREhffZ3Pj4CGgSq5fq
	hsrdAOhCdcQ8tWVsJsIGQe+nH+SZx/+qvFYldXZVt8usgMY7Dx/0LtwiDayCN+dx5Uymko5OFq1
	m/TUDjZV4AfCZi0yoFWOu3bBoy1GXNx/Mn0DMuqPcuJIDASUmgKAiO3UA/KUi0RJkv0BVZVHzlu
	JaijcPYBSLnsg6Z3IxSz81V2j8hyjyQyd4sCRsqdLojYG/O8IPmKH9lDiFRJYooFdUUkkdfirK+
	/34lnHZM+BqPvuvUUT8LUaw3Urs+k8XBaQDMidwrpX6dP1HTQQRg7ILt7ryIDuB8SPsz59z09xe
	s/6riAWxAMo9fjvmV4OyFuVLfPXZoSpm0L89AjGOm3wRCdIE9bQN1e957mVSsnWJ9c3tiipX2BT
	9QnjAcY6mqLkn/pgFsY260VndoRzl+vDqRzwhzB0=
X-Received: by 2002:a05:6402:510f:b0:6c6:953e:427d with SMTP id 4fb4d7f45d1cf-6d2ffabd2a0mr12873799a12.8.1798627569254;
        Wed, 30 Dec 2026 02:46:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:04 +0000
Subject: [PATCH v10 3/9] pmdomain: samsung: convert to using regmap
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
Message-Id: <20261230-gs101-pd-v10-3-634993bf6c3e@linaro.org>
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

Convert the existing MMIO accesses to a regmap wrapper so a follow-up
commit can acquire the PMU-created regmap without changing the rest of
the driver.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/Kconfig             |   1 +
 drivers/pmdomain/samsung/exynos-pm-domains.c | 115 ++++++++++++++++++++-------
 2 files changed, 89 insertions(+), 27 deletions(-)

diff --git a/drivers/pmdomain/samsung/Kconfig b/drivers/pmdomain/samsung/Kconfig
index 0debfe36b00a..f7f21953ccae 100644
--- a/drivers/pmdomain/samsung/Kconfig
+++ b/drivers/pmdomain/samsung/Kconfig
@@ -4,5 +4,6 @@ if SOC_SAMSUNG
 config EXYNOS_PM_DOMAINS
 	bool "Exynos PM domains" if COMPILE_TEST
 	depends on (ARCH_EXYNOS && PM_GENERIC_DOMAINS) || COMPILE_TEST
+	select REGMAP_MMIO
 
 endif
diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 5716835f4864..8aedbf0d300b 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -9,15 +9,18 @@
 // conjunction with runtime-pm. Support for both device-tree and non-device-tree
 // based power domain support is included.
 
-#include <linux/io.h>
+#include <linux/delay.h>
 #include <linux/err.h>
+#include <linux/io.h>
+#include <linux/ioport.h>
+#include <linux/limits.h>
+#include <linux/minmax.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
-#include <linux/slab.h>
 #include <linux/pm_domain.h>
-#include <linux/delay.h>
-#include <linux/of.h>
-#include <linux/of_address.h>
 #include <linux/pm_runtime.h>
+#include <linux/regmap.h>
+#include <linux/slab.h>
 
 struct exynos_pm_domain_config {
 	/* Value for LOCAL_PWR_CFG and STATUS fields for each domain */
@@ -28,7 +31,7 @@ struct exynos_pm_domain_config {
  * Exynos specific wrapper around the generic power domain
  */
 struct exynos_pm_domain {
-	void __iomem *base;
+	struct regmap *regmap;
 	struct device *dev;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
@@ -37,32 +40,51 @@ struct exynos_pm_domain {
 static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 {
 	struct exynos_pm_domain *pd;
-	void __iomem *base;
 	u32 timeout, pwr;
-	char *op;
+	int err;
 
 	pd = container_of(domain, struct exynos_pm_domain, pd);
-	base = pd->base;
 
 	pwr = power_on ? pd->local_pwr_cfg : 0;
-	writel_relaxed(pwr, base);
+	err = regmap_write(pd->regmap, 0, pwr);
+	if (err) {
+		dev_err(pd->dev,
+			"Regmap write for power domain %s %sable failed: %d\n",
+			domain->name, power_on ? "en" : "dis", err);
+		return err;
+	}
 
-	/* Wait max 1ms */
+	/*
+	 * Wait up to 10 sleep retries (~1 ms). Avoid
+	 * regmap_read_poll_timeout{,_atomic}() because their ktime_get()-based
+	 * 1 ms timeout can expire after a single iteration during early boot
+	 * when clock resolution is 10 ms. Counting retries avoids that and
+	 * skips ktime_get() when the first read already matches, whereas
+	 * iopoll's atomic helper busy-waits.
+	 */
 	timeout = 10;
+	while (true) {
+		unsigned int val;
+
+		err = regmap_read(pd->regmap, 0x4, &val);
+		if (err || (val & pd->local_pwr_cfg) == pwr)
+			break;
 
-	while ((readl_relaxed(base + 0x4) & pd->local_pwr_cfg) != pwr) {
 		if (!timeout) {
-			op = (power_on) ? "enable" : "disable";
-			dev_err(pd->dev, "Power domain %s %s failed\n",
-				domain->name, op);
-			return -ETIMEDOUT;
+			err = -ETIMEDOUT;
+			break;
 		}
+
 		timeout--;
 		cpu_relax();
 		usleep_range(80, 100);
 	}
 
-	return 0;
+	if (err)
+		dev_err(pd->dev, "Power domain %s %sable failed: %d\n",
+			domain->name, power_on ? "en" : "dis", err);
+
+	return err;
 }
 
 static int exynos_pd_power_on(struct generic_pm_domain *domain)
@@ -104,6 +126,31 @@ static const char *exynos_get_domain_name(struct device *dev,
 	return devm_kstrdup_const(dev, name, GFP_KERNEL);
 }
 
+static struct regmap *exynos_pd_init_regmap(struct device *dev,
+					    const struct resource *res)
+{
+	const struct regmap_config reg_config = {
+		.reg_bits = 32,
+		.val_bits = 32,
+		.reg_stride = sizeof(u32),
+		.use_relaxed_mmio = true,
+		.max_register = min(resource_size(res) - sizeof(u32), UINT_MAX),
+	};
+	struct regmap *regmap;
+	void __iomem *base;
+
+	base = devm_ioremap(dev, res->start, resource_size(res));
+	if (!base)
+		return ERR_PTR(-ENOMEM);
+
+	regmap = devm_regmap_init_mmio(dev, base, &reg_config);
+	if (IS_ERR(regmap))
+		return dev_err_cast_probe(dev, regmap,
+					  "failed to init regmap\n");
+
+	return regmap;
+}
+
 static int exynos_pd_probe(struct platform_device *pdev)
 {
 	const struct exynos_pm_domain_config *pm_domain_cfg;
@@ -111,6 +158,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	struct device_node *np = dev->of_node;
 	struct of_phandle_args child, parent;
 	struct exynos_pm_domain *pd;
+	struct resource *res;
+	unsigned int val;
 	int on, ret;
 
 	pm_domain_cfg = of_device_get_match_data(dev);
@@ -124,9 +173,21 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (!pd->pd.name)
 		return -ENOMEM;
 
-	pd->base = of_iomap(np, 0);
-	if (!pd->base)
-		return -ENODEV;
+	/*
+	 * The resource typically points into the address space of the PMU.
+	 * Therefore, avoid using devm_platform_get_and_ioremap_resource() and
+	 * instead use platform_get_resource() and devm_ioremap() to avoid
+	 * conflicts due to address space overlap.
+	 */
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res)
+		return dev_err_probe(dev, -ENXIO, "missing IO resources\n");
+	if (resource_size(res) < 8)
+		return dev_err_probe(dev, -EINVAL, "IO resource too small\n");
+
+	pd->regmap = exynos_pd_init_regmap(dev, res);
+	if (IS_ERR(pd->regmap))
+		return PTR_ERR(pd->regmap);
 
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;
@@ -141,16 +202,20 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	    of_device_is_compatible(np, "samsung,exynos4210-pd"))
 		exynos_pd_power_off(&pd->pd);
 
-	on = readl_relaxed(pd->base + 0x4) & pd->local_pwr_cfg;
+	ret = regmap_read(pd->regmap, 0x4, &val);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read status\n");
+
+	on = val & pd->local_pwr_cfg;
 
 	ret = pm_genpd_init(&pd->pd, NULL, !on);
 	if (ret)
-		goto unmap;
+		return ret;
 
 	ret = of_genpd_add_provider_simple(np, &pd->pd);
 	if (ret) {
 		pm_genpd_remove(&pd->pd);
-		goto unmap;
+		return ret;
 	}
 
 	if (of_parse_phandle_with_args(np, "power-domains",
@@ -169,10 +234,6 @@ static int exynos_pd_probe(struct platform_device *pdev)
 
 	pm_runtime_enable(dev);
 	return 0;
-
-unmap:
-	iounmap(pd->base);
-	return ret;
 }
 
 static struct platform_driver exynos_pd_driver = {

-- 
2.98.0.rc2.307.g244b56dba8-goog

