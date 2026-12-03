Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338235;
	b=r6rg143PkQ+US3rqogPgmW+Y5+tkdmzstx5vXEsQ4JqQLs1akM39IqF/tW8S7Jm6D2XG
	 yHzYjzX488E61LxLKzjr7BS1hPhoZfYW+JkxdMJY7gQamhEZF37qEShF2zvHajH46JwfS
	 ZB/Ofgy8CTIy4DDkadEcQaKqy5KxMK6Fvm5Qg+o0lRT3geA+ZtSxGZm9BCDG6M9ph3xgv
	 tcXZTSEmvqBvZhstKl3FeSNmGsP4tmzZTN+mfEKro2ZzDL9xevt3ifpnTCKsbkQE+XMCB
	 +7bpF/14xiUVxdc70do5l8mWUR82UlyQxdaogZ2CqmJb7m9GSQKoFblPe9gJi0PaH/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338235;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=myw2I19m1KaWvGgL43/UJAFKH9J8ywWRGVjfmWYdyDg=;
	b=T6ht9rGT8a4u5lPQQDJyDm4SzKoEE32iStNWLKCf37Pw+shqwP6oFYbJkLaQzLekwAMo
	 YBq+7PA8ZWAo1Jtg3n4C8zKKnwRwUEu2MMLp2I5/iXTnkvpVq0iuLmEpJSqvm9/UxTiPG
	 A2wuTMfRvtYwELlAPXBqxQdWnUum1KucH3dT4TdMm7ST8ikxTp29ng5VTKQ+3kxeoMQ6G
	 gVk0Fy5Umvd6+jNSh+OCzC4IbmYEz7wHcKXSsPR5NEudJXC7rmk2tPO0emx88h9IEemBT
	 CMjhG3Sru8xCMHObtJhdlkNAi88JRLTl1SOvyjukk8kBT2iqV/R5ukAsjafQl39n58w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=UTKWGJoT;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3DE606A33C
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 22:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3DE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=UTKWGJoT
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261203225032euoutp01d8908f8640ec744384170a167889e9e1~t4BrMpDZx2848528485euoutp01I
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 22:50:32 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261203225032euoutp01d8908f8640ec744384170a167889e9e1~t4BrMpDZx2848528485euoutp01I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796338232;
	bh=myw2I19m1KaWvGgL43/UJAFKH9J8ywWRGVjfmWYdyDg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=UTKWGJoTUv+jl9ilh5YVKH8FLrFZ1csrvJ39tMpDwjRBJlEj5yoRmHHBZ9nUSmLLL
	 P6XXddW/nJ+37kKtvMK+OTGktT6EVeR5HYelaTq6uLXLO1icI2euje2ZAoJghnUF4H
	 DJ1F1ugIuhMQcty8VEg2OAr5jHu2heB79uO9D40c=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261203225031eucas1p2c360c41996be25d0d35a95a97ddc4766~t4BqTQOzO0632306323eucas1p2_;
	Thu,  3 Dec 2026 22:50:31 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203225030eusmtip14c42c717ef9fb01c13006fa86b08f64a~t4BpszAIq3228232282eusmtip1_;
	Thu,  3 Dec 2026 22:50:30 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Frederic Weisbecker
	<frederic@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>
Subject: [PATCH v2 3/4] ARM: exynos: Enter AFTR only when other cores are
 powered down
Date: Thu,  3 Dec 2026 23:50:10 +0100
Message-ID: <20261203225013.4186872-4-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261203225031eucas1p2c360c41996be25d0d35a95a97ddc4766
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261203225031eucas1p2c360c41996be25d0d35a95a97ddc4766
X-EPHeader: CA
X-CMS-RootMailID: 20261203225031eucas1p2c360c41996be25d0d35a95a97ddc4766
References: <20261203225013.4186872-1-m.szyprowski@samsung.com>
	<CGME20261203225031eucas1p2c360c41996be25d0d35a95a97ddc4766@eucas1p2.samsung.com>

The non-coupled Exynos cpuidle driver (used on Exynos4212, Exynos4412 and
Exynos5250) lets CPU0 enter AFTR mode when num_online_cpus() == 1. This
is not enough to ensure that the other cores are really powered down:

- during CPU hotplug-in, exynos_boot_secondary() returns as soon as the
  secondary core leaves the holding pen, long before it marks itself
  online, so CPU0 goes idle in __cpu_up() and enters AFTR while the
  secondary core is already running with caches enabled,

- during CPU hotplug-out, the core is marked offline long before it
  reaches WFI in exynos_cpu_die() and there is no .cpu_kill callback to
  wait for it, so CPU0 can enter AFTR while the dying core is still
  flushing its caches.

This leads to memory corruption or bus errors, like the following crash
observed on Exynos4412-based Trats2 board with multi_v7_defconfig (with
PL310_ERRATA_769419 enabled, arch_cpu_idle_enter() accesses the L2 cache
controller) during the CPU hotplug test:

Unhandled fault: imprecise external abort (0x1c06) at 0x00018000
[00018000] *pgd=00000000
Internal error: : 1c06 [#1] SMP ARM
...
PC is at cpuidle_get_cpu_driver+0x0/0x28
LR is at do_idle+0xc4/0x340
...
 cpuidle_get_cpu_driver from do_idle+0xc4/0x340
 do_idle from cpu_startup_entry+0x28/0x2c
 cpu_startup_entry from secondary_start_kernel+0x114/0x11c
 secondary_start_kernel from 0x4031d0a4

Fix this by checking the power state of the other cores in the PMU before
entering AFTR mode and falling back to WFI if any of them is still
powered. Only the current CPU can power up a secondary core when it is
the only online one, so the check is not racy.

The same situation can happen in the coupled cpuidle driver (used on
Exynos3250 and Exynos4210): when CPU1 is already marked offline but is
still powered, exynos_cpu0_enter_aftr() skips waiting for it. Propagate
the error returned by exynos_enter_aftr() there, so cpuidle core doesn't
account the rejected AFTR entry as a successful C1 state transition.

Fixes: 118f5c1d5518 ("ARM: EXYNOS: cpuidle: fix AFTR mode check")
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/mach-exynos/common.h    |  2 +-
 arch/arm/mach-exynos/pm.c        | 40 +++++++++++++++++++++++++++++---
 drivers/cpuidle/cpuidle-exynos.c | 10 ++++----
 3 files changed, 44 insertions(+), 8 deletions(-)

diff --git a/arch/arm/mach-exynos/common.h b/arch/arm/mach-exynos/common.h
index f4c0d33a29e2..30787e23b066 100644
--- a/arch/arm/mach-exynos/common.h
+++ b/arch/arm/mach-exynos/common.h
@@ -144,7 +144,7 @@ extern void exynos_cpu_save_register(void);
 extern void exynos_cpu_restore_register(void);
 extern void exynos_pm_central_suspend(void);
 extern int exynos_pm_central_resume(void);
-extern void exynos_enter_aftr(void);
+extern int exynos_enter_aftr(void);
 #ifdef CONFIG_SMP
 extern void exynos_scu_enable(void);
 #else
diff --git a/arch/arm/mach-exynos/pm.c b/arch/arm/mach-exynos/pm.c
index 6806af6fcb0b..2cf692003030 100644
--- a/arch/arm/mach-exynos/pm.c
+++ b/arch/arm/mach-exynos/pm.c
@@ -18,6 +18,7 @@
 #include <linux/soc/samsung/exynos-pmu.h>
 
 #include <asm/firmware.h>
+#include <asm/smp_plat.h>
 #include <asm/smp_scu.h>
 #include <asm/suspend.h>
 #include <asm/cacheflush.h>
@@ -151,10 +152,37 @@ static int exynos_aftr_finisher(unsigned long flags)
 	return 1;
 }
 
-void exynos_enter_aftr(void)
+/*
+ * AFTR mode can be entered only when all other cores are powered down.
+ * Checking the cpu online mask is not enough for that: a secondary core is
+ * already running for a while before it is marked online (the boot cpu
+ * waits for it in idle) and it is still running for a while after it has
+ * been marked offline (until it reaches WFI in exynos_cpu_die()).
+ */
+static bool exynos_other_cores_powered(void)
+{
+	unsigned int cpu, this_cpu = smp_processor_id();
+
+	if (!IS_ENABLED(CONFIG_SMP))
+		return false;
+
+	for_each_possible_cpu(cpu) {
+		u32 core_id = MPIDR_AFFINITY_LEVEL(cpu_logical_map(cpu), 0);
+
+		if (cpu != this_cpu && exynos_cpu_power_state(core_id))
+			return true;
+	}
+
+	return false;
+}
+
+int exynos_enter_aftr(void)
 {
 	unsigned int cpuid = smp_processor_id();
 
+	if (exynos_other_cores_powered())
+		return -EBUSY;
+
 	cpu_pm_enter();
 
 	if (soc_is_exynos3250())
@@ -182,6 +210,8 @@ void exynos_enter_aftr(void)
 		exynos_clear_boot_flag(cpuid, C2_STATE);
 
 	cpu_pm_exit();
+
+	return 0;
 }
 
 #if defined(CONFIG_SMP) && defined(CONFIG_ARM_EXYNOS_CPUIDLE)
@@ -227,8 +257,12 @@ static int exynos_cpu0_enter_aftr(void)
 		}
 	}
 
-	exynos_enter_aftr();
-	ret = 0;
+	/*
+	 * CPU1 might be already marked offline, but still not powered down
+	 * (i.e. not yet reached WFI in exynos_cpu_die()), so AFTR has to be
+	 * rejected in such case.
+	 */
+	ret = exynos_enter_aftr();
 
 abort:
 	if (cpu_online(1)) {
diff --git a/drivers/cpuidle/cpuidle-exynos.c b/drivers/cpuidle/cpuidle-exynos.c
index b2b5666e0515..65fb2d9ce952 100644
--- a/drivers/cpuidle/cpuidle-exynos.c
+++ b/drivers/cpuidle/cpuidle-exynos.c
@@ -22,7 +22,7 @@
 static atomic_t exynos_idle_barrier;
 
 static struct cpuidle_exynos_data *exynos_cpuidle_pdata;
-static void (*exynos_enter_aftr)(void);
+static int (*exynos_enter_aftr)(void);
 
 static int exynos_enter_coupled_lowpower(struct cpuidle_device *dev,
 					 struct cpuidle_driver *drv,
@@ -65,10 +65,12 @@ static int exynos_enter_lowpower(struct cpuidle_device *dev,
 	if (num_online_cpus() > 1 || dev->cpu != 0)
 		new_index = drv->safe_state_index;
 
-	if (new_index == 0)
-		return arm_cpuidle_simple_enter(dev, drv, new_index);
+	/* Fall back to WFI if other cores have not been powered down yet */
+	if (new_index != 0 && !exynos_enter_aftr())
+		return new_index;
 
-	exynos_enter_aftr();
+	new_index = drv->safe_state_index;
+	arm_cpuidle_simple_enter(dev, drv, new_index);
 
 	return new_index;
 }
-- 
2.43.0

