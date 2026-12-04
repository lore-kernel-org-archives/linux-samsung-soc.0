Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383056;
	b=UZtG3/PiCUfNP61Woa6K3zxt+whvS8ayEjwC7NGYf7YuvLW4DkSUBU7PIZqiDLzC/ta7
	 wG2eSPDX9WXUFxjA4DXkFG6Z2wzH2k4WpBHNzzirCVyIH7u5o3yE3in2+Ldg/sVwFBAzl
	 yAVvINTjfPn7pa+nI4JUTw0rtTDCWQlpIga9GcI1pahXCw1mvNcuaZHUjNbjuq3VGxobu
	 iCYdRz30LhA9uI/82/pWqmada0LSp8I196DurrVWFu/C9unRlpsHB27I1yC0RP9zrz/vP
	 KWZxFmlLBf65V2+w/cmFBEUPWRt13IyYnFh6//q7zAan+zxJU1dqbB7fZNv6dn7n29w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383056;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=+6eFl9VN1CYDPT20EVBP/thyBmXkXhIWire9smx522A=;
	b=w+gnjOsNAowc+/PZYZw5os9ooHixCwtuuRUAf+v90RBWmLJusm+Qay+pMQOMuM+Kb/MG
	 a/1BoKWHKaZsW2YBoj3e4LfG5V+TdL5wV2DsxhYVN97tfvc0LMnYuxrb1ulPydX7UZqym
	 HkqNQdZs1sGHCJhOmC0kDNJsT+2WoswuztwiOc8FJi+zmX9hBi+X79v3Txcr3PVQ0Gk8n
	 3p6EgNg+JksX+kKidbTHU9cRc3V2pkEOgqvHc6v4R58o83XlRAcAN19Gb/cNMVHzfkChY
	 HhedFWUAE/r1iAhWQaBQB+vUvnht2OXwKB6CBABy7LvZJ7ek2cyTj3yj7jSpk2pPDTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=tzldU8vw;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAB3606A33F
	for <linux-samsung-soc@vger.kernel.org>; Fri,  4 Dec 2026 11:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BAB3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=tzldU8vw
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261204111732euoutp027b7773844bb2882c2f9bfc2ad9993dee~uCN5s1Qqd2730227302euoutp02O
	for <linux-samsung-soc@vger.kernel.org>; Fri,  4 Dec 2026 11:17:32 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261204111732euoutp027b7773844bb2882c2f9bfc2ad9993dee~uCN5s1Qqd2730227302euoutp02O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796383052;
	bh=+6eFl9VN1CYDPT20EVBP/thyBmXkXhIWire9smx522A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=tzldU8vwo0RPgKXvgKHnXzrXmWC8NegGbLFBuRa7ZT2S9DL8qqqjpNE/GdlrjOMf0
	 yN6X2Zo/Mo/aeixX0ZEwjKYGCnjkm1arCImemdD1eprQeF46IZFj7q86vQCRkWcl9e
	 xHNVu/d1CH9AXS/+eQbQvQY/6EaXwGwaTDbZbWh0=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261204111731eucas1p2169b219892268e3f873afbf641dab061~uCN427Fo01491314913eucas1p2L;
	Fri,  4 Dec 2026 11:17:31 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261204111730eusmtip2fb1f8ade5fc9474dccf73da9ded7982f~uCN371KrV1384813848eusmtip2K;
	Fri,  4 Dec 2026 11:17:30 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Frederic Weisbecker
	<frederic@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>
Subject: [PATCH v3 2/4] ARM: exynos: Preserve ARM core options across
 suspend
Date: Fri,  4 Dec 2026 12:17:19 +0100
Message-ID: <20261204111722.1354682-3-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204111722.1354682-1-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261204111731eucas1p2169b219892268e3f873afbf641dab061
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261204111731eucas1p2169b219892268e3f873afbf641dab061
X-EPHeader: CA
X-CMS-RootMailID: 20261204111731eucas1p2169b219892268e3f873afbf641dab061
References: <20261204111722.1354682-1-m.szyprowski@samsung.com>
	<CGME20261204111731eucas1p2169b219892268e3f873afbf641dab061@eucas1p2.samsung.com>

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

