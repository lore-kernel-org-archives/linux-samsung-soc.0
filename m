Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213787;
	b=ve0iaTcygWjqedQbublWl0nEpKkAXCEtZlJNcKa6r5lCPn9r7picM1CRUi9N/bcnt2yk
	 u3U6B8o/aVej6fu5m/YZKY7prLlqsTTDfu5Xv9zId91ScMddCLQ7XaTAWRLj/jYSArJEk
	 itW6Vg3pLEP37EG5PPAIgWNJLjmoiWr8EBqSKEEfSgtuV9uSKqJA7fJrN03ypjvkgVuLX
	 Q0KkDSkTdsqNOpKjaq+2gyWAcK2nQWwphknzjGWqnZRU6mRTC0+7uoJujeKw1p8y1nBOs
	 GPod/MXkeg1to0JiEwNHBvg12Yn3b+c6yfCM6to35WFQdxNdLYaPbTqWaubCGWy41BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213787;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=EOaohlUBdOlyNsy2iO0Oy1cSY2Nx7OBDaKEsQ/WiM9c=;
	b=NE2ghfoRtEM1P6+PJfz45w+dIDj7/IEe+U+4HYFDPnekeTzHdPTk8AwjDL6YhNK1+qW2
	 ya5yRb/N/uxLN7hOY2SniODt0ZhahwSXybK76pATX9xcnerlWcxvrTBiKuniL2YmRFGbg
	 ua+gvIVR3fOznnuY0FMc/ngyNceMj6FvSR08CTuZcAbEiL2x0/NjoJMWfQCF8FJfhZN3H
	 gDB948d0YmnmIzGb87MsYE+GrD7tRp8uylpi7iqYE6jEo3CdP9eaMYOxoniTmGwtePM6R
	 ZfCn3lmcI34iWOHdvU5MwM6Zkj1vEKi+AEK5bwMFJrsR7zKEVKkTJK0cpWwgB1RqGRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=lhAyDktm;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06402606A323
	for <linux-samsung-soc@vger.kernel.org>; Wed,  2 Dec 2026 12:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06402606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=lhAyDktm
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261202121618euoutp022f61cc574eaa407fcf3e087697bffbe5~tbupLwvRV0694906949euoutp02Q
	for <linux-samsung-soc@vger.kernel.org>; Wed,  2 Dec 2026 12:16:18 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261202121618euoutp022f61cc574eaa407fcf3e087697bffbe5~tbupLwvRV0694906949euoutp02Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796213779;
	bh=EOaohlUBdOlyNsy2iO0Oy1cSY2Nx7OBDaKEsQ/WiM9c=;
	h=From:To:Cc:Subject:Date:References:From;
	b=lhAyDktm+YMCHjzJhELo1KqZhyHwZOfDgaTyJGrkus8VttBU75BZWivSipgkIRN7A
	 UwqVUHLswdlJLjRV0kfeZmJaEGXrLtrGuYSJtHNVpM3mmEArBcf2/o3WCiuBeVTl2j
	 A0RIGk6hXLv6MpNSvpE+0L2QO4HUXt71441/5Yaw=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202121618eucas1p2d1f36e8de70cfab72cea9ce1171d8939~tbuo2HAAO0987509875eucas1p2P;
	Wed,  2 Dec 2026 12:16:18 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202121618eusmtip21bd88088700a46621e106e92d3525e5c~tbuoS3G7E0598405984eusmtip2P;
	Wed,  2 Dec 2026 12:16:17 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Ulf Hansson
	<ulfh@kernel.org>, Peter Zijlstra <peterz@infradead.org>
Subject: [PATCH 0/4] Fix long-standing issues in legacy exynos-cpuidle
 driver
Date: Wed,  2 Dec 2026 13:14:33 +0100
Message-ID: <20261202121441.1707512-1-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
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
X-CMS-MailID: 20261202121618eucas1p2d1f36e8de70cfab72cea9ce1171d8939
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202121618eucas1p2d1f36e8de70cfab72cea9ce1171d8939
X-EPHeader: CA
X-CMS-RootMailID: 20261202121618eucas1p2d1f36e8de70cfab72cea9ce1171d8939
References: <CGME20261202121618eucas1p2d1f36e8de70cfab72cea9ce1171d8939@eucas1p2.samsung.com>

Hi All,

I had some spare LLM tokens to burn, so I decided to investigate the
long-standing issues in the legacy Exynos CPU-idle code. This patchset
is a result of that. Most issues were related to the Exynos AFTR (ARM
Off, Top Running) handling. They lead to random memory corruption,
crashes and RCU warnings on Exynos3250, Exynos4210, Exynos4212/4412 and
Exynos5250 based boards. They show up mainly in CPU-idle stress tests,
in CPU hotplug tests and after a system suspend/resume cycle.

Patch #1 fixes the coupled AFTR mode (Exynos3250 and Exynos4210). There
CPU1 was powered down while its data cache and SMP coherency were still
enabled, so dirty cache lines migrated to it were lost.

Patch #2 restores the ARM_CORE_OPTION registers of the secondary CPUs after
system suspend on Exynos4210. Without this the coupled AFTR mode stops
working after resume.

Patch #3 fixes the non-coupled AFTR mode (Exynos4212, Exynos4412 and
Exynos5250). Checking num_online_cpus() is not enough to know that the
other cores are really powered down during CPU hotplug, so the patch checks
their power state in the PMU before entering AFTR.

Patch #4 fixes the 'RCU not watching' warnings. These have been triggered
since cpu_pm_enter()/cpu_pm_exit() stopped handling RCU on their own. The
patch marks the AFTR states with CPUIDLE_FLAG_RCU_IDLE and calls
ct_cpuidle_enter()/ct_cpuidle_exit() only around cpu_suspend().

The patches are ordered to ease backporting to the stable kernels.
Patches #1-#3 fix issues that go back to v4.x and don't depend on the
RCU idle rework, so they apply to all the maintained stable trees. Patch
#4 fixes an issue introduced in v6.3, so it comes last and is needed
only in v6.3+ trees.

Note: these patches have been developed with the help of an LLM-based
coding assistant under author's supervision. All of them have been
reviewed and tested on real hardware: Trats (Exynos4210), Trats2
(Exynos4412), Rinato (Exynos3250) and Snow (Exynos5250).

Best regards
Marek Szyprowski


Patch summary:

Marek Szyprowski (4):
  ARM: exynos: Exit coherency before powering down CPU1 in coupled AFTR
  ARM: exynos: Preserve ARM core options across suspend
  ARM: exynos: Enter AFTR only when other cores are powered down
  cpuidle: exynos: Let AFTR state handle RCU idle itself

 arch/arm/mach-exynos/common.h    |  2 +-
 arch/arm/mach-exynos/pm.c        | 65 ++++++++++++++++++++++++++++++--
 arch/arm/mach-exynos/suspend.c   | 29 ++++++++++++++
 drivers/cpuidle/cpuidle-exynos.c | 22 +++++++----
 4 files changed, 106 insertions(+), 12 deletions(-)

-- 
2.43.0

