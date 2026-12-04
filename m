Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383054;
	b=Wl0iIutXKhwz9wLaQgMrNO42CGaIgSkYDbX6zoNGRi6w3FffQU3HuLlt4apkXlegV2IG
	 qJumhMnlkPZje2RL/tc52eU+duIPPlloCKaJPNf5/g9VK3I0l6cvdSj4dj/xUVEjdcikv
	 qd99w+oHw/3uQROaFlaN/hN6JnKGe33L2Y0QI+gKCATayAaJF1NyaX0xTDAIxpB0ptW71
	 P/nBjiiFO20feBQYoCxwOXSnaki9UIVMy81HVvv+MQyjzYWnc1I33PASgDPQ3ye1is/fx
	 //NyvMJlI4NKWqV/sj/Gy5Qo/lPknO0MdzqC49gbCYGlg/MB5+8npoqN0tfiuzLUANw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383054;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=olVPjCSGf497li8WQhaTcOdYSPHwlVYaqnbeNf2k5uo=;
	b=fBAJnTa68qWm+bgxIyhqwttdOOMlvsoYeLena151ZQnuPdKME9zJUU5x+GFm1Lh+eB7s
	 3CdaPiVlbgE/g8mSLYqEmXCZ1IrL6tzWOwcmX/V3AmbcpVwGF6Zzv2VhQfwPa1h7E8/c3
	 NTOLNbSDqZ0gCvO1gC6g3/xmL8Mkxz6hsGSmX72V5StVh1YluI47pbKTC4RSwC16tN2R1
	 tbJQwKw0uctlWDfPVokCqnuWK7TPpYka7xgLBJnLkBSUK0K5SNi6xQlHHZP68v3CZVu6a
	 l7/i4jjcR9InB0VyPvQLzMRPF8TSIAd6ekS2EaL//DBGLxAc4DCQ1tz9fPFbdTeWqFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="SL/Nbl7N";
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB944606A33A
	for <linux-samsung-soc@vger.kernel.org>; Fri,  4 Dec 2026 11:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB944606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=SL/Nbl7N
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261204111731euoutp014d24fbea396bdc2c7f401718ba183553~uCN4T2zeR0597105971euoutp01F
	for <linux-samsung-soc@vger.kernel.org>; Fri,  4 Dec 2026 11:17:31 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261204111731euoutp014d24fbea396bdc2c7f401718ba183553~uCN4T2zeR0597105971euoutp01F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796383051;
	bh=olVPjCSGf497li8WQhaTcOdYSPHwlVYaqnbeNf2k5uo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SL/Nbl7Np/zxeEOa8wTpiEr0RF/QYG6HFMIEyNkRzmqmt+fR89G9jyeh9zXYDXUB8
	 YWdfNOHlRQhaLQ+aw9GSW8DOjy571nOGF5MFTgDf9E3cc9aHWLt9T6pKYJne0Fo8Jo
	 bol7Q23E/24RO6SH6WH7s7XRr4bOJEiW6tiYTTDE=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261204111730eucas1p221e55a40b55c52e499a56eb1d7a9a013~uCN3i81co1921019210eucas1p24;
	Fri,  4 Dec 2026 11:17:30 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261204111729eusmtip2b2ba603ba4a4c85efc0f6302abc322a5~uCN2ogZZi0786407864eusmtip2h;
	Fri,  4 Dec 2026 11:17:29 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Frederic Weisbecker
	<frederic@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>
Subject: [PATCH v3 1/4] ARM: exynos: Exit coherency before powering down
 CPU1 in coupled AFTR
Date: Fri,  4 Dec 2026 12:17:18 +0100
Message-ID: <20261204111722.1354682-2-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261204111730eucas1p221e55a40b55c52e499a56eb1d7a9a013
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261204111730eucas1p221e55a40b55c52e499a56eb1d7a9a013
X-EPHeader: CA
X-CMS-RootMailID: 20261204111730eucas1p221e55a40b55c52e499a56eb1d7a9a013
References: <20261204111722.1354682-1-m.szyprowski@samsung.com>
	<CGME20261204111730eucas1p221e55a40b55c52e499a56eb1d7a9a013@eucas1p2.samsung.com>

In the coupled AFTR mode, CPU1 is powered down from exynos_wfi_finisher()
with the data cache and the SMP coherency still enabled. Between the
cache flush and the actual power down, dirty cache lines might be migrated
from CPU0 to the CPU1 L1 cache by the coherency logic. Those lines are then
lost together with the CPU1 power, what leads to random memory corruption,
like the following crash observed on Exynos3250 based Rinato board during
a cpuidle stress test:

Unable to handle kernel NULL pointer dereference at virtual address 00000010 when read
...
PC is at __lock_acquire+0x4c/0x2a14
LR is at lock_acquire+0x140/0x3d8
...
 lock_acquire from _raw_spin_lock+0x38/0x48
 _raw_spin_lock from pte_offset_map_lock+0x74/0x134
 pte_offset_map_lock from filemap_map_pages+0x1d4/0xa1c
 ...

Fix this by disabling the data cache, flushing it and exiting coherency
with v7_exit_coherency_flush() before entering WFI, like it is already
done in the CPU hotplug code. Flush all cache levels on Exynos3250 like
before, while on Exynos4210 flushing L1 is enough, as its L2 is the
outer PL310 cache. Then enter WFI directly instead of calling
cpu_do_idle(), as no memory access is allowed while the data cache is
disabled. Restore the coherency and data cache if the power down is
aborted.

Fixes: 712eddf70225 ("cpuidle: exynos: add coupled cpuidle support for exynos4210")
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/mach-exynos/pm.c | 34 ++++++++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/arch/arm/mach-exynos/pm.c b/arch/arm/mach-exynos/pm.c
index 0019d21bff90..19d8bffbbcae 100644
--- a/arch/arm/mach-exynos/pm.c
+++ b/arch/arm/mach-exynos/pm.c
@@ -21,6 +21,7 @@
 #include <asm/smp_scu.h>
 #include <asm/suspend.h>
 #include <asm/cacheflush.h>
+#include <asm/cp15.h>
 
 #include "common.h"
 
@@ -278,9 +279,38 @@ static int exynos_cpu0_enter_aftr(void)
 
 static int exynos_wfi_finisher(unsigned long flags)
 {
+	unsigned int v;
+
+	/*
+	 * Disable D-cache and exit coherency before powering down, otherwise
+	 * dirty cache lines migrated from the other cpu might get lost.
+	 */
 	if (soc_is_exynos3250())
-		flush_cache_all();
-	cpu_do_idle();
+		v7_exit_coherency_flush(all);
+	else
+		v7_exit_coherency_flush(louis);
+
+	/*
+	 * No memory access is allowed until the D-cache is enabled again,
+	 * so don't use cpu_do_idle(), which goes through cpu_vtable on
+	 * CONFIG_BIG_LITTLE kernels.
+	 */
+	wfi();
+
+	/* Power down has been aborted, restore coherency and D-cache */
+	asm volatile(
+	"	.arch	armv7-a\n"
+	"	mrc	p15, 0, %0, c1, c0, 1\n"
+	"	orr	%0, %0, %2\n"
+	"	mcr	p15, 0, %0, c1, c0, 1\n"
+	"	isb\n"
+	"	mrc	p15, 0, %0, c1, c0, 0\n"
+	"	orr	%0, %0, %1\n"
+	"	mcr	p15, 0, %0, c1, c0, 0\n"
+	"	isb\n"
+	  : "=&r" (v)
+	  : "Ir" (CR_C), "Ir" (0x40)
+	  : "cc", "memory");
 
 	return -1;
 }
-- 
2.43.0

