Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826231;
	b=JHl8Mhuvguz/f3YslJ254OXBSePrJhsMFGOtSRQIAQL0VeiX9f9kvSdMqWL38nRe2zq/
	 HzRIHSiFodHlZoDZPkAzRRLc+ym3yXYU+ctoiXL6PvXMawPYKHfg7KBKQBp/Fn10R5Y5F
	 pq34mPDM0STYusn4WDhfSZ/ErVHaLlO9ODhXjNAwt/L4E3xJXgGPIcWRl/4gW67QWF2ue
	 jfsupapqIuxD0pRM96W4hVxPKSPlt8etgq/VFXbZU7kmkIbmcO3XIzQqWR/Vl1dxulwHe
	 1JGPfEQhJsC8ASzl9rf1u3kK0kxGSqz5oWBFdnW3SEAJPFM+9HosimNSKKeh5f3PbOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826231;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=X3xKWaxFIzaetqAjLo/G2Dw7NIR6a7SfPBxmXAe3VSs=;
	b=dqt1IOhgbkizz2seRGaMhGlYlihLV05Ns+gJkxFyjZbNDyHbReO2RH+C/jaZ6rkxEiZI
	 ghmZpfC5kO8hVKw3enMnbIX/nN8h9fjTv3xt36L5E3e+cg624jZvcDVIfAPdXk04tCPn3
	 ZaMO43ugLWjP6pbByCRsThaGESZMmeFmQbLrRktw8+y7YEhkXYHsRlAKCjkZ1pnMY83Vi
	 uxoZi9kRa0d8jNdQmOiIhkfKg14ve3U22Ku9GL7HFMhrxCdOdeFBHCDD5py84b3r6sJl9
	 S3BfdiX5MVsRg9I+uu3ObylPgwDcw6hkr8/3lbWcyR18IsS73Kap15P4mW8OvGHXrSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=pNU0huwp;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30EFC606A32D
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 14:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30EFC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=pNU0huwp
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261209142348euoutp027f70091fca43c5a513365befea9cf94a~vm_9W79IL2222522225euoutp02w
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 14:23:48 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261209142348euoutp027f70091fca43c5a513365befea9cf94a~vm_9W79IL2222522225euoutp02w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796826228;
	bh=X3xKWaxFIzaetqAjLo/G2Dw7NIR6a7SfPBxmXAe3VSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pNU0huwpVe8ZS2uVEzEKpRyHJQYhZHj5VVBvOaHaTZR4TAfuHtkHyH/EAVh/Oh59w
	 XHLTgfamCMwZndoukJaTbd9VRDrbokYkR9ENh/qTRZC5kRXLpmGWtnoMee/BBEBP+O
	 ykDGPEG1p93hePTdP62FQVUONtnRDNCw2FjhnCB8=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261209142348eucas1p11182f6042516e0ba5ecc1184728d8360~vm_9FARxL1609216092eucas1p1i;
	Wed,  9 Dec 2026 14:23:48 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142347eusmtip207b6768dd382616a4ac6aea4999f56ad~vm_8rlorQ1203512035eusmtip2R;
	Wed,  9 Dec 2026 14:23:47 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Russell King <linux@armlinux.org.uk>
Subject: [PATCH 1/5] ARM: exynos: Don't instrument the AFTR power down code
Date: Wed,  9 Dec 2026 15:23:07 +0100
Message-ID: <20261209142316.2669067-2-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209142316.2669067-1-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261209142348eucas1p11182f6042516e0ba5ecc1184728d8360
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209142348eucas1p11182f6042516e0ba5ecc1184728d8360
X-EPHeader: CA
X-CMS-RootMailID: 20261209142348eucas1p11182f6042516e0ba5ecc1184728d8360
References: <20261209142316.2669067-1-m.szyprowski@samsung.com>
	<CGME20261209142348eucas1p11182f6042516e0ba5ecc1184728d8360@eucas1p1.samsung.com>

exynos_wfi_finisher() runs with the data cache disabled and the SMP
coherency switched off, so it must not do any memory access between
v7_exit_coherency_flush() and WFI. It is marked with __cpuidle, but that
relies on __no_sanitize_coverage, which expands to nothing with GCC older
than 12, so such compilers still emit a call to __sanitizer_cov_trace_pc()
in the function with CONFIG_KCOV_INSTRUMENT_ALL. The call accesses memory
bypassing the caches, so it can read stale data, get lost or even hang.
The same applies to the other instrumentation options, which can't be
fully disabled on a per-function basis because of the static inline
helpers the function uses.

Fix this by disabling the instrumentation for the whole pm.o.

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/mach-exynos/Makefile | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm/mach-exynos/Makefile b/arch/arm/mach-exynos/Makefile
index 53fa363c8e44..f54dfc1f8a36 100644
--- a/arch/arm/mach-exynos/Makefile
+++ b/arch/arm/mach-exynos/Makefile
@@ -8,6 +8,16 @@ obj-$(CONFIG_ARCH_EXYNOS)	+= exynos.o exynos-smc.o firmware.o
 obj-$(CONFIG_EXYNOS_CPU_SUSPEND) += pm.o sleep.o
 obj-$(CONFIG_PM_SLEEP)		+= suspend.o
 
+# exynos_wfi_finisher() in pm.c runs with the data cache and coherency
+# disabled, so it must not be instrumented, as that might access memory
+# (including by using exclusive load/stores).
+KCOV_INSTRUMENT_pm.o		:= n
+GCOV_PROFILE_pm.o		:= n
+KASAN_SANITIZE_pm.o		:= n
+KCSAN_SANITIZE_pm.o		:= n
+UBSAN_SANITIZE_pm.o		:= n
+CFLAGS_REMOVE_pm.o		= $(CC_FLAGS_FTRACE)
+
 obj-$(CONFIG_SMP)		+= platsmp.o headsmp.o
 
 obj-$(CONFIG_EXYNOS_MCPM)	+= mcpm-exynos.o
-- 
2.43.0

