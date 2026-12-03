Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338233;
	b=kkwdEqXZoAGDl9GO+UtlfTjLqO+2rC/J2THLoVmnrRLDCeJmg0Ahdg07JfJGjMxB8VjS
	 M358Ey1ks7Q8baBgmHDP3D0xKdvL2Jhx/Oy4UpcUnyue9rIrIZIJN8/X1Ofjq2Zo4Bty2
	 4OXtNClRj7XS8J/PwBceuJuKMgxaQ1Zj0duBoSYnhuT9rrMO8BJ8CrhK4jAoRSwEQPKvW
	 7K/8TE++yb3S9lJesprpo21f9fdiFA4TJo8tPzwUeOoLveSP+5YT18FP+/W/Vsc6qFftd
	 jL4R8OxIAZFpe5l8k4Bg04PZoTGdOekLvfLJfXXugT8ocKfmk9UPGLjWluAbn3IAcxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338233;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=+6eFl9VN1CYDPT20EVBP/thyBmXkXhIWire9smx522A=;
	b=y3m20XC+1htL4LAgNpM9HiLM1rjYT/3cKDXvYzaXZj3QipgFVhOhe3mMvhJtusRnEBnQ
	 3TBG+qHHKqYKppKiNP1kCK6Q74v4a/GS1/F5/XGnFfStv4NTiSuwJHL9QRyz6jf2lVtE0
	 hFKplLwuE1KK9bRD/2T9iwsRS7m5R/YAx3JGBJ7AR/ziTpxc6SyZrbfda99SygHejR9eU
	 DcvbTqsfmaMSZD600Prg5StR7mhSmKAIvGoiMB1QOaAWPpjv6wNnolaGAcEoGmdzhjg7y
	 RcQbTurV380mix9cxsbOOfrhX6RQAQkhsANIIlsZweqbY8W2DCmRWbN3+qmXxZ4AWSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=bfvHJght;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC7D606A332
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 22:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC7D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=bfvHJght
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261203225031euoutp01186f1999141c098462f023052e891787~t4BqNI2hO2848528485euoutp01G
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 22:50:31 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261203225031euoutp01186f1999141c098462f023052e891787~t4BqNI2hO2848528485euoutp01G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796338231;
	bh=+6eFl9VN1CYDPT20EVBP/thyBmXkXhIWire9smx522A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bfvHJght7VDf545joI23eFfbTus6x3NhoT3CzNG/aRyHzO8SF77SU/SX5JgT2kDjs
	 0Pqjq/uhsgbSs5IiC4y3NsIcBdmJHHeBYExeBzQo+zncKXJousgQMqclPUZCkBlEpA
	 TW1uumovyc839xTBQ1+wDD7XnGVflcBMYEPvy8dI=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261203225030eucas1p168111b528e9ce66f49badc0765efbd54~t4BpnZAva2454024540eucas1p1O;
	Thu,  3 Dec 2026 22:50:30 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203225029eusmtip16444e7571a12631ac5952e4ae90edc9f~t4BpAh82R3226132261eusmtip1-;
	Thu,  3 Dec 2026 22:50:29 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Frederic Weisbecker
	<frederic@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>
Subject: [PATCH v2 2/4] ARM: exynos: Preserve ARM core options across
 suspend
Date: Thu,  3 Dec 2026 23:50:09 +0100
Message-ID: <20261203225013.4186872-3-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203225013.4186872-1-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261203225030eucas1p168111b528e9ce66f49badc0765efbd54
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261203225030eucas1p168111b528e9ce66f49badc0765efbd54
X-EPHeader: CA
X-CMS-RootMailID: 20261203225030eucas1p168111b528e9ce66f49badc0765efbd54
References: <20261203225013.4186872-1-m.szyprowski@samsung.com>
	<CGME20261203225030eucas1p168111b528e9ce66f49badc0765efbd54@eucas1p1.samsung.com>

Exynos4210 loses the ARM_CORE_OPTION registers for secondary CPUs during
system sleep. This clears the USE_STANDBYWFI and USE_STANDBYWFE bits and
prevents coupled AFTR idle from working after resume.

Save the option registers for all possible CPUs before suspend and restore
them on resume so coupled cpuidle remains operational after system
suspend/resume cycle.

Fixes: 712eddf70225 ("cpuidle: exynos: add coupled cpuidle support for exynos4210")
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/mach-exynos/suspend.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm/mach-exynos/suspend.c b/arch/arm/mach-exynos/suspend.c
index 22d723553f62..6a436c64020a 100644
--- a/arch/arm/mach-exynos/suspend.c
+++ b/arch/arm/mach-exynos/suspend.c
@@ -375,9 +375,36 @@ static void exynos5420_pm_prepare(void)
 	pmu_raw_writel(tmp, EXYNOS5420_PSGEN_OPTION);
 }
 
+/*
+ * The ARM_CORE_OPTION registers of the secondary CPUs are not retained
+ * across the system sleep on Exynos4210. The coupled AFTR mode relies on
+ * the USE_STANDBYWFI and USE_STANDBYWFE bits set there, so save and restore
+ * them.
+ */
+static u32 exynos_core_option[CONFIG_NR_CPUS];
+
+static void exynos_pm_save_core_option(void)
+{
+	unsigned int i;
+
+	for (i = 0; i < num_possible_cpus(); i++)
+		exynos_core_option[i] =
+			pmu_raw_readl(EXYNOS_ARM_CORE_OPTION(i));
+}
+
+static void exynos_pm_restore_core_option(void)
+{
+	unsigned int i;
+
+	for (i = 0; i < num_possible_cpus(); i++)
+		pmu_raw_writel(exynos_core_option[i],
+			       EXYNOS_ARM_CORE_OPTION(i));
+}
 
 static int exynos_pm_suspend(void *data)
 {
+	exynos_pm_save_core_option();
+
 	exynos_pm_central_suspend();
 
 	/* Setting SEQ_OPTION register */
@@ -412,6 +439,8 @@ static void exynos_pm_resume(void *data)
 {
 	u32 cpuid = read_cpuid_part();
 
+	exynos_pm_restore_core_option();
+
 	if (exynos_pm_central_resume())
 		goto early_wakeup;
 
-- 
2.43.0

