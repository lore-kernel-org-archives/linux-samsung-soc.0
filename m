Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575830;
	b=bEo87CRzprr8KfGYnvAS3Hxk+1VzosS4uH9Xpz8u1ul3c5tUGX9/5/hUE4QnsVO3jByv
	 HK+mefafHqCLm7XeAsRB756Q7pCZVOGsOAQAQ2Rh3nlfM7oqdC3QNT64l2ycw6eoNhvSS
	 TM+SNLWWoJ47AM+PmM89ZPGE80GMaGfe8L3S007+MkvMqyC9kz1V0u1AipF5SX1QPMJkK
	 54m7nNeEk571AzntNgWq37APWwaxtmAfclhi92/BjoivPUFouuIpPd+0Dx4QRRCrAuSM6
	 445aHLE/P34nbEEl7TeUQ60LAJsI+Lu66DdSFcJqUaRuXptxrrUsZHn1ULIWVRP7/Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vo4BngLNR9wLPXLz7U0btENzJjpR/JuEGFTNPgOmDSw=;
	b=cvoONaI81eDsH12yylZgmEL9c294wEWA99bZbAJjLWLFMEFJ6Zwa7d3ylaYDJ0lFacP/
	 0ayprhe5f7/r20CErXQuMnCTAiOyFSvMqBsHa9Ty45gK3D5N2o191XALE0xUiJVaqx4B/
	 bg+2HaKP+YETYPhmChc4fAO8XvFUAly7xCFSV1umq8p09NfFV37hTSrnNRJBxvULny/pT
	 QDNnDDtc/tRM6IZ05b5RHu2UPVIgQ0yvRNSZVKSoJvgwHrufWNJyQcIsdoAJ0or1XqF0e
	 RAmVWSypZ8ABPjIGezYG8ZoUdXoAff8kYkVspGIyj2vXyViENib83mDX4WuO19e9etw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okhvQITI;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC82260A381F
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 20:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC82260A381F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okhvQITI
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5607be82928so106630411cf.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 12:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575829; x=1799180629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vo4BngLNR9wLPXLz7U0btENzJjpR/JuEGFTNPgOmDSw=;
        b=okhvQITIM3wpVDYoGE6+xN9Zj5AWoECFWdo+fbEIK+s5ekjeCWqe8eo9nXWGBg0ACM
         nDv+j51zT6SAD3HzBhKL3aTCx96T7TRne5WOaTTT+DxggS5K1e+mCNsfyix83+E0/W8p
         kfpitflWQU8sRXGOohVA/HU///SMlLSDVlNd0qCNYASdkxYnH5JS+cCgHgSFh3OuWS6d
         al4v6FQJ+UpAFBniJFHOhb4s/9VkrrczPJB7vLTwukSPY9HnKrxW7Ey8wYjf32OjRaTL
         xSH15/JkU9chr0zkEwxvkCX5k+QLLSxHMa7K3/LcKPPz6gVx38psD2wuQ2nwYMWwfUGt
         6Mng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575829; x=1799180629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vo4BngLNR9wLPXLz7U0btENzJjpR/JuEGFTNPgOmDSw=;
        b=ud8tFSYJWEfxw1BmDznVYYN5bR9VFkSaRtOutNk7Yr1vUfNEKDlik9Bi+iwqqRbGpR
         usZkeVlw+HJiriFVGRIZbUuZ/qYe4ihV2vGxc7tjbuJn8Dvw46/De5xSuQ5mB7HOzRHR
         WhTMuOxcwWZOSr0yKm7XHwEbI7sphDNueYWd9brKdQK2q3Rd92DLpVk1GjXQf9QtHx07
         v91Y3ZzelG7uKztTd7gXktuAyZckGnWx3VhbwnaR7MnrBaUpL2z4rPXBDKPpHWoC/EOo
         b9FLP95O0IRvfOC1fYt5vF6ppvNvIy0f+eKk0MmWcCFanbBtcEp3Dct6dytxzd3H4md8
         aORg==
X-Forwarded-Encrypted: i=1; AL+hErGI9a61BHwFmJFcEqokt+9pQVNLIdTM94XPOfuoeCK/YMbeIXnYvNx469GfatZlOdp8KD1btfO9n1aZiHF//dzszw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHD+dMKLASQ9CNVFG8Kvl20rcuth+ycUvUbGzpkn1b0+EWM/VE3
	DoWfiemghS+1tiRPSjHJb+N+ReC0vTsWB7SJMqgpseLPpMDgV255t9Pc
X-Gm-Gg: AZFdTZfCnfOVMTjXk8zmcnqoZ6YQBxAohbBAc4EK3D6KE3mH/8ulti9HvTim8xuU2ZK
	xzWFMyIY6ZhgxVdji0IFVYuXW8VLlaC7mFbugQ7V9KsYphCBk0sJDQgezFoUoi6iZDJBSxWF8vC
	0n4hpaGIYeSZ0QuN9mJRQeXRA8i7o58q1vH+OZ2sjS9C283hi9MgFhUDVt42yN8CnoqcBmrE6+4
	p2cEV63MsyWWrHGB7VFPJjthM3NegAaGHuMV0FfY9TqHYTG7U36VGUj8DoxDBth6gVCaAXGBk6Z
	jdjb42czib81NK32MPz5h8y8lqzEFkUr0AIhObcwfJkit/WSm3MJNpRbqlvRrKTSomk5tVFYuAU
	V55JNUMJkfNt1dpGO8eMPVror1ydMtteucbYOx8j9oveNLWSNilbLS1RyO1CJ5t3fyNZP3HbwJ5
	DfRtQqqp4+snZ9SfN0GtQyRHN72NiwXJpYkV2r6vsCySTOnDHMbV0mf8vXq/nGHEfsfqH6pW8Hk
	Ivhv77TA4HBmpVINZ85/mz0kq6KIiDu2PbgpIpLoFrkQW6CEHo0wOrwkH0HpFuwUpPJQbDVQqHK
	HuSexOqj1Q486/0OmAoYYgurZExCiUVbSRsp1/WFONBK232wiwlashF2bq8shr4m1RZx1yrk4YB
	v/NaArJGb8gMUIaU63q6OfNZ0XqVxTMvlAbghYvumN75g3/5qsLzm56BRLIbZBSjAZmZYfMXP3B
	hAvVhhWA==
X-Received: by 2002:ac8:5984:0:b0:560:34b3:37b with SMTP id d75a77b69052e-5608f4c3d01mr362107061cf.14.1798575828701;
        Tue, 29 Dec 2026 12:23:48 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:48 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 09/12] soc: samsung: exynos-pmu: Add support for gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:52 -0500
Message-ID: <20261229201955.731569-10-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The PMU registers of Google Tensor G3 (GS301) and Google Tensor G4 (GS401)
can only be written by the firmware, with the same call as on gs101. A
direct write results in an SError. The firmware has its own list of the
registers that it allows, and returns an error for the others. The
watchdogs, the reboot modes and the pin controllers need this driver before
they can probe.

The clock output driver does not know these PMUs, so its probe would fail.
It also writes to the registers directly on resume. Do not create its
device for them.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/soc/samsung/exynos-pmu.c | 15 +++++++++++++--
 drivers/soc/samsung/exynos-pmu.h |  3 +++
 drivers/soc/samsung/gs101-pmu.c  |  5 +++++
 3 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/samsung/exynos-pmu.c b/drivers/soc/samsung/exynos-pmu.c
index 702f7d21eda7..91ef9582da0f 100644
--- a/drivers/soc/samsung/exynos-pmu.c
+++ b/drivers/soc/samsung/exynos-pmu.c
@@ -128,6 +128,9 @@ static const struct of_device_id exynos_pmu_of_device_ids[] = {
 	{
 		.compatible = "google,gs101-pmu",
 		.data = &gs101_pmu_data,
+	}, {
+		.compatible = "google,gs301-pmu",
+		.data = &gs301_pmu_data,
 	}, {
 		.compatible = "samsung,exynos3250-pmu",
 		.data = exynos_pmu_data_arm_ptr(exynos3250_pmu_data),
@@ -514,6 +517,15 @@ static void destroy_cpuhp_and_cpuidle(void)
 		cpuhp_remove_state(pmu_context->cpuhp_online_state);
 }
 
+static int exynos_pmu_add_clkout(struct device *dev)
+{
+	if (pmu_context->pmu_data && pmu_context->pmu_data->no_clkout)
+		return 0;
+
+	return devm_mfd_add_devices(dev, PLATFORM_DEVID_NONE, exynos_pmu_devs,
+				    ARRAY_SIZE(exynos_pmu_devs), NULL, 0, NULL);
+}
+
 static int exynos_pmu_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -591,8 +603,7 @@ static int exynos_pmu_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, pmu_context);
 
-	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_NONE, exynos_pmu_devs,
-				   ARRAY_SIZE(exynos_pmu_devs), NULL, 0, NULL);
+	ret = exynos_pmu_add_clkout(dev);
 	if (ret) {
 		if (pmu_context->pmu_data && pmu_context->pmu_data->pmu_cpuhp)
 			destroy_cpuhp_and_cpuidle();
diff --git a/drivers/soc/samsung/exynos-pmu.h b/drivers/soc/samsung/exynos-pmu.h
index fbe381e2a2e1..a985f1616711 100644
--- a/drivers/soc/samsung/exynos-pmu.h
+++ b/drivers/soc/samsung/exynos-pmu.h
@@ -32,6 +32,7 @@ struct exynos_pmu_conf {
  * @pmu_cpuhp: Whether or not extra handling is required for CPU hotplug and
  *             CPUidle outside of standard PSCI calls, due to non-compliant
  *             firmware.
+ * @no_clkout: Do not create the device for the clock output.
  * @pmu_init: Optional init function.
  * @powerdown_conf: Optional callback before entering target system states:
  *                  SYS_AFTR, SYS_LPA, SYS_SLEEP. This will be invoked before
@@ -50,6 +51,7 @@ struct exynos_pmu_data {
 	const struct exynos_pmu_conf *pmu_config_extra;
 	bool pmu_secure;
 	bool pmu_cpuhp;
+	bool no_clkout;
 
 	void (*pmu_init)(void);
 	void (*powerdown_conf)(enum sys_powerdown);
@@ -71,6 +73,7 @@ extern const struct exynos_pmu_data exynos5250_pmu_data;
 extern const struct exynos_pmu_data exynos5420_pmu_data;
 #endif
 extern const struct exynos_pmu_data gs101_pmu_data;
+extern const struct exynos_pmu_data gs301_pmu_data;
 
 extern void pmu_raw_writel(u32 val, u32 offset);
 extern u32 pmu_raw_readl(u32 offset);
diff --git a/drivers/soc/samsung/gs101-pmu.c b/drivers/soc/samsung/gs101-pmu.c
index 17dadc1b9c6e..a49db8ec0e72 100644
--- a/drivers/soc/samsung/gs101-pmu.c
+++ b/drivers/soc/samsung/gs101-pmu.c
@@ -329,6 +329,11 @@ const struct exynos_pmu_data gs101_pmu_data = {
 	.wr_table = &gs101_pmu_wr_table,
 };
 
+const struct exynos_pmu_data gs301_pmu_data = {
+	.pmu_secure = true,
+	.no_clkout = true,
+};
+
 /*
  * Tensor SoCs are configured so that PMU_ALIVE registers can only be written
  * from EL3, but are still read accessible. As Linux needs to write some of
-- 
2.98.0

