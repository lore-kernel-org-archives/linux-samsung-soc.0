Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826231;
	b=YK5w/As2YS6y4l6kvgHOMz4jdznGLCgaxPs/6KOz9naVrwCGE0ozD8tFECmKIRL2ey2u
	 TcKP+X8g0GuvLjDWPotUl74okLcJkbsAPJmux2n7RtALvrH7guBYWI1NFnPM0w/GRFWBf
	 THF/Jb49RbeytYHspm8fRNHPg4PZMxolnez0rGN8G9mBYtel2AyfEY0foil8x88ZWU4/+
	 uyN4rr81ybkBF3rSsWe/etXU/mzZxbIU0XFqhqb9Rzn+cqJ8V0o3Lw9P5wNiVG6g0NM9S
	 BwFAjrvXHbcBja2rldi9ZR+2jWz0nmHrsXEjA8YGNu/BKv1xm6WKHHnJ7ZwGvpRcE6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826231;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=YJeX8FqTnAPUZxWIjPVYPlzcc//IlmivnMFseV24JPY=;
	b=U4gpZgxz0VFYoBtlLgEmbqCu4DXyrhIg23aPJHUFKYBOHYfud7sZ6eW2Y4Bd52JuriN9
	 YxDU2KukMAIvlpYlg0AVLkg9x6DSdNnBWAi7YOrwjsjk9WIhJdf4DnrvUO8x/0S6Q4sv2
	 bIugrat47HvhQn9dgnnbpbpT4NZxoHxvrJ+TMYCNyNU505Vb8bcNC4QBaTnUrZFXFhm1G
	 2RhIcAo5wap74XCHPqWaky8Q8IG1bS5S521B1yBMOnBfCUulXDk2h/QnFoQnvaRHldElI
	 6/Wt9KFz8HYJWTOc/0WK8OkAvWvzTb+3j2KdWXPROymL8TQtbUuN2NQl/fjKtPLBSEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Y8v8BhTO;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E76606A336
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 14:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E76606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Y8v8BhTO
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261209142349euoutp02321b6e2d3235f95aef217c07f4fc7c2d~vm_919jAJ2222522225euoutp02x
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 14:23:49 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261209142349euoutp02321b6e2d3235f95aef217c07f4fc7c2d~vm_919jAJ2222522225euoutp02x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796826229;
	bh=YJeX8FqTnAPUZxWIjPVYPlzcc//IlmivnMFseV24JPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Y8v8BhTOmrlvJjLcl4uSIU5c/ojwBVL+/RS4zevnhzMmB1vcZg5njzs8wuxQUBeC1
	 XIXTsWSXX3sJiP36bnjqNMod7a2OMaSugT6TDfhsykL9bdfyIwFRpAFQDsx1TM4Iel
	 cgDzXCOoCCN78OY9QDqNw8onlk6ERsjc2g3jtghQ=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142348eucas1p2571690ab78ae698f9c816ff89d74593f~vm_9j6QSk1175611756eucas1p2h;
	Wed,  9 Dec 2026 14:23:48 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142348eusmtip2ecad965d9fba0286cfcfdf76b1ab4fc6~vm_9Ka1gn1071610716eusmtip2z;
	Wed,  9 Dec 2026 14:23:48 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Russell King <linux@armlinux.org.uk>
Subject: [PATCH 2/5] ARM: exynos: Don't instrument the CPU hotplug code
Date: Wed,  9 Dec 2026 15:23:08 +0100
Message-ID: <20261209142316.2669067-3-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261209142348eucas1p2571690ab78ae698f9c816ff89d74593f
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209142348eucas1p2571690ab78ae698f9c816ff89d74593f
X-EPHeader: CA
X-CMS-RootMailID: 20261209142348eucas1p2571690ab78ae698f9c816ff89d74593f
References: <20261209142316.2669067-1-m.szyprowski@samsung.com>
	<CGME20261209142348eucas1p2571690ab78ae698f9c816ff89d74593f@eucas1p2.samsung.com>

exynos_cpu_die() runs with the data cache disabled and the SMP coherency
switched off, so it must not do any memory access, which is not intended
there, between v7_exit_coherency_flush() and the moment the data cache is
enabled again. The compiler instrumentation is free to add such accesses
to any function: with CONFIG_KCOV_INSTRUMENT_ALL calls to
__sanitizer_cov_trace_pc() are emitted in the basic blocks of the
function and of the helpers it calls, with CONFIG_GCOV_PROFILE_ALL the
profile counters are updated there using exclusive load/stores and with
CONFIG_FUNCTION_TRACER calls to mcount are added to the called functions.
Such accesses bypass the caches and the dirty lines which might still be
held there, so they can read stale data, get lost or even hang on the
exclusive access.

Marking the individual functions as noinstr is not enough, because the
code also uses a number of static inline helpers (like the MMIO
accessors), which get instrumented too and are not inlined into
non-instrumentable functions in such builds. Fix this by disabling the
instrumentation for the whole platsmp.o instead.

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/mach-exynos/Makefile | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm/mach-exynos/Makefile b/arch/arm/mach-exynos/Makefile
index 33de1cac9ef5..4d5cbb1d62a6 100644
--- a/arch/arm/mach-exynos/Makefile
+++ b/arch/arm/mach-exynos/Makefile
@@ -21,5 +21,15 @@ CFLAGS_REMOVE_pm.o		= $(CC_FLAGS_FTRACE)
 
 obj-$(CONFIG_SMP)		+= platsmp.o headsmp.o
 
+# exynos_cpu_die() runs with the data cache and coherency disabled, so it
+# must not be instrumented, as that might access memory (including by using
+# exclusive load/stores).
+KCOV_INSTRUMENT_platsmp.o	:= n
+GCOV_PROFILE_platsmp.o		:= n
+KASAN_SANITIZE_platsmp.o	:= n
+KCSAN_SANITIZE_platsmp.o	:= n
+UBSAN_SANITIZE_platsmp.o	:= n
+CFLAGS_REMOVE_platsmp.o		= $(CC_FLAGS_FTRACE)
+
 obj-$(CONFIG_EXYNOS_MCPM)	+= mcpm-exynos.o
 CFLAGS_mcpm-exynos.o		+= -march=armv7-a
-- 
2.43.0

