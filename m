Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826232;
	b=h8WhHK3WqrjfkMFPiFY+KM1drF/2MGSYEfrg1x1OKBrwqUQ3kgJJ3LFbFFXHRx9Fg9A4
	 5A8m+z9zcFLVVcFpOCxOnsFVmFqPrQIDgeMGTzmwO7O1Vuc5I1u9UKG8h7Hclzh7rfGeq
	 bU+fKApowHFUeVQfXszHuPvPM7zVIqd7rh7eSAFksW3SO81I9TyasFDqYTr4rI1udCYxg
	 +VmQuFZTfC4a2d5RR11rmstbXF3c5TJY1tEIeq5esSoT0NxWxomSLQoDxY/fgg4niaXxd
	 AHP6fXEPQmd2venjzYo0HbQAszR0yw/OLrV2qka6B2QrUubPG6zBg/uwTfHYXdfrl1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826232;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=K0dn/GLHOn3BrLbVOjxjyNfldJVdDihzrrcxXvrqCGI=;
	b=UrvQqMQrkAcpyw80ptlwWnYYHG8ps0MgNcuUdiMfM7Wnx6fsHmupuWc43+YYPUXBOEUy
	 /JECNJwyq4KtGcJNiHmlvi93cyNGr4Av73nI8OSZKjRofgh4vO8DRaMpISBP5SWJyULr6
	 yVlE49mxtgW56AYhw/+7kzbOYDjB0Cgwgx7LIzND1065TyJqviBaiZ6w1H0MDQ465Cz70
	 S4lhNp1+fk5kftJB30qvxCqaxdd0qyVQpc1eE3RkD9Mp/y0P7zxmQ9B7kEIvi6Jzqt6D0
	 lC09ugyjNAoUHzRp7QBEySqnjH6HJZNdYCN9D05Xp3hPn1z6KR4AU/ztsnqkk5KgkKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=S2jEJ28l;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD05606A338
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 14:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD05606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=S2jEJ28l
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261209142350euoutp0194f041bac722ff4dfdea56dfe4c4e1af~vm__xxCC23252332523euoutp012
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 14:23:50 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261209142350euoutp0194f041bac722ff4dfdea56dfe4c4e1af~vm__xxCC23252332523euoutp012
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796826230;
	bh=K0dn/GLHOn3BrLbVOjxjyNfldJVdDihzrrcxXvrqCGI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=S2jEJ28lS83VnkiknKCOCDZbv6zWhUiQZTICmN56iErr7CfmrxEQzz6FNDNds5K/F
	 oN/Sg+KvyipdfKxib2YejKr/qcdLZmPOzZ17CpSPThB58tU0WjsuWQ8j4CfXsCnrFG
	 Fne4ghIv7fjWLUlikPs8LQQyjgXEBeUDzvWDuxqw=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142349eucas1p23d2a3265a13337db75dc24e44421f834~vm__gMU951175211752eucas1p2m;
	Wed,  9 Dec 2026 14:23:49 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142349eusmtip2d69fe6b95d8debf7a10bf9bdfd464a25~vm__HaB8G0728307283eusmtip2Z;
	Wed,  9 Dec 2026 14:23:49 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Russell King <linux@armlinux.org.uk>
Subject: [PATCH 4/5] ARM: mcpm: Don't instrument the power down code
Date: Wed,  9 Dec 2026 15:23:10 +0100
Message-ID: <20261209142316.2669067-5-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261209142349eucas1p23d2a3265a13337db75dc24e44421f834
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209142349eucas1p23d2a3265a13337db75dc24e44421f834
X-EPHeader: CA
X-CMS-RootMailID: 20261209142349eucas1p23d2a3265a13337db75dc24e44421f834
References: <20261209142316.2669067-1-m.szyprowski@samsung.com>
	<CGME20261209142349eucas1p23d2a3265a13337db75dc24e44421f834@eucas1p2.samsung.com>

mcpm_cpu_power_down() disables the data cache and exits the coherency
using the platform callbacks and then updates the MCPM state, executes
WFI and finally resets the CPU, so it must not do any memory access,
which is not intended there, after the platform callbacks are called.
The compiler instrumentation is free to add such accesses: with
CONFIG_KCOV_INSTRUMENT_ALL calls to __sanitizer_cov_trace_pc() are
emitted in the basic blocks of the function and of the helpers it calls,
with CONFIG_GCOV_PROFILE_ALL the profile counters are updated there
using exclusive load/stores. Such accesses bypass the caches and the
dirty lines which might still be held there, so they can read stale data,
get lost or even hang on the exclusive access.

Fixing the function (and its static helpers) with noinstr is not enough,
because the sync_cache_*() helpers called from them are static inline
ones and get instrumented too. Fix this by disabling the instrumentation
for the whole mcpm_entry.o, extending the opt-out that is already done
for the function tracer.

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/common/Makefile | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm/common/Makefile b/arch/arm/common/Makefile
index 9733381074e0..8f4f3f6fcbbe 100644
--- a/arch/arm/common/Makefile
+++ b/arch/arm/common/Makefile
@@ -13,5 +13,13 @@ obj-$(CONFIG_SHARP_SCOOP)	+= scoop.o
 obj-$(CONFIG_CPU_V7)		+= secure_cntvoff.o
 obj-$(CONFIG_MCPM)		+= mcpm_head.o mcpm_entry.o mcpm_platsmp.o vlock.o
 CFLAGS_REMOVE_mcpm_entry.o	= -pg
+# mcpm_cpu_power_down() runs with the data cache and coherency disabled, so
+# it must not be instrumented, as that might access memory (including by using
+# exclusive load/stores).
+KCOV_INSTRUMENT_mcpm_entry.o	:= n
+GCOV_PROFILE_mcpm_entry.o	:= n
+KASAN_SANITIZE_mcpm_entry.o	:= n
+KCSAN_SANITIZE_mcpm_entry.o	:= n
+UBSAN_SANITIZE_mcpm_entry.o	:= n
 obj-$(CONFIG_BL_SWITCHER)	+= bL_switcher.o
 obj-$(CONFIG_BL_SWITCHER_DUMMY_IF) += bL_switcher_dummy_if.o
-- 
2.43.0

