Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213787;
	b=1Mag1BIrQgOWIVw0pc3DzUXr1BO9JzVt6qVeDCs1RkM4Vitp+zOtirnuAcLYRVi3LW4L
	 BuNrZb1LXMtkK64/PNYJqtR/vpXeJafYBo6bId/QQep6XHusvFTDVoRzPQQxgUrgSgfGA
	 SqZVKxNKg4/za7tpMyd0hEbaDmXfqKMqzM5vBIsYXTMFrZ1i8nzZ9Yv+cTE2JU4sQcuMJ
	 rQ+Tk0eJ/3IGDwzRXBf0DgCo2uvV/wiuysiHJP3Cqz7Ml7U4Yw3Q+jg0QHbXSnwnxJYiL
	 hxDtwUiUZKmEw4/QrWQAy4+CggVqYS4sqKwK6TlLR2YTs03YHrR2Ckdv8rpJc5fmCJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213787;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=+6eFl9VN1CYDPT20EVBP/thyBmXkXhIWire9smx522A=;
	b=NW3Wf8WWG1+xEouSA+sw2XFY49f6lhMVbx4eLuNIpV3K9Mho16zRR9iXHOdYpTl2+uO1
	 fWWeod1RlP1Hy85oMYLW+QdEgDAtVWrakVGlBaVAoHYRE7rZsTdxPIPyYNzA+hLDPc/sC
	 DteWyNa66llAdYZxzdG9R7QZUrCTTE2xxcfiPginUVVTltjJOq3X3AOSSzaZOPtv1BUNB
	 +qVysZOS8/5zMjSuzY2rdm4Q7NNvrdYBQdVGNkF3WHqkIbR1wKhzR2soEjq8lv12VxitR
	 sJRPSG7osYjJz8jz6xNDYRJC5bbNbbOrshs1wJkVUgmFRWJnmZ1INc1CPH6rtxfE/6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=sXEntWgX;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37135606A32D
	for <linux-samsung-soc@vger.kernel.org>; Wed,  2 Dec 2026 12:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37135606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=sXEntWgX
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261202121620euoutp02c112d454ff0643f4e80e51650981f8ca~tbuqYabny0694406944euoutp02Y
	for <linux-samsung-soc@vger.kernel.org>; Wed,  2 Dec 2026 12:16:20 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261202121620euoutp02c112d454ff0643f4e80e51650981f8ca~tbuqYabny0694406944euoutp02Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796213780;
	bh=+6eFl9VN1CYDPT20EVBP/thyBmXkXhIWire9smx522A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=sXEntWgXFBxEYofroXzxkaKEDnsOh5lgyYyBisaqNunNyjmIUuDBtGJj4+Gx6KkrJ
	 1lmNX4e+uz9nsE7MfX0paEpSKBmyZicuwIKFHjcALlDz+vnutQXUI/2NuE1jZFjYJv
	 WXJVgRojY/Nyy2lUIr7OwC+C0Kjhr5DJ0ge/5i2o=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261202121619eucas1p19b08bc41a5a7decce0725178330cfe72~tbuqGzhNk3269432694eucas1p1W;
	Wed,  2 Dec 2026 12:16:19 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202121619eusmtip2c7b59576f0bf038ad1040190734614cb~tbupjfGFU3244532445eusmtip2d;
	Wed,  2 Dec 2026 12:16:19 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Ulf Hansson
	<ulfh@kernel.org>, Peter Zijlstra <peterz@infradead.org>
Subject: [PATCH 2/4] ARM: exynos: Preserve ARM core options across suspend
Date: Wed,  2 Dec 2026 13:14:35 +0100
Message-ID: <20261202121441.1707512-3-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202121441.1707512-1-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261202121619eucas1p19b08bc41a5a7decce0725178330cfe72
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202121619eucas1p19b08bc41a5a7decce0725178330cfe72
X-EPHeader: CA
X-CMS-RootMailID: 20261202121619eucas1p19b08bc41a5a7decce0725178330cfe72
References: <20261202121441.1707512-1-m.szyprowski@samsung.com>
	<CGME20261202121619eucas1p19b08bc41a5a7decce0725178330cfe72@eucas1p1.samsung.com>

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

