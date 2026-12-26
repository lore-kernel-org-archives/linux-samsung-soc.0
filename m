Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798300541;
	b=Cd374jCx/kCOry5Bzk/WXgXmexeUvFJaVWgVPiuspXae+SJLO73FNJoxWLAXc8vqpy2D
	 ye5aXe+QbjjqFnPqt/KyZk6KiUixDiwY0y2KvaFmJYq0I72Q8JOiDiw/txOHz/cHXZ9j7
	 o/aJyPbzZjsAfC4RQIK0yDZRYogbWXbKF0gB+t9ujkYcZv0MeboAT5fO+Moz1Z6vXfEuT
	 HdU6UcjTNU8+NBL12yCGSChVDAvnyqPooTo4gqRmKM+qc7eimIt97j5y86KS2+3oKdA//
	 VK+g+0YOwgE5t0gW1TuDpnWs1lruBiul4AcQ8+EaOWZJXgKm8SfBz0kLbIM6sr3yjqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798300541;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=+YY1vZbyMGkckPcHAXgMkDiT7DMr9V8z4+tsT3GZzeE=;
	b=Xl55tKMFmm8ETNNbO/cInWlE/5IrJoDaWC1zGd8SFb8W68BeQJObq0bXwFYyNYSAdWWN
	 Ky75aIy92xyKjyWhnV099sFfmr0A+fb47ZfY43DLGMF+F016EHSeitMcSjLcsiISPpXl5
	 33EFvgXz0shM24S1XlVEgA+f9qAEnfnU9BXTv6rr/020hfD8RxzPR/MBHxdICDZLOsJ+j
	 0MuAX3ieU3D58DLtDogj4CUw5uf/gwJFSDVEMmcjIKr7UWyDvsIjxfBe9jVjiNOT/5Pzs
	 6l3dNBljsnvZkfodsi91ynyeTBa4feIrbSh0V6cOZCb9meVzqSo5eKWR60sbKWBPiUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lineageos.org;
	spf=pass smtp.mailfrom=fe-bounces.lineageos.org;
	dkim=pass header.d=lineageos.org header.i=@lineageos.org header.a=rsa-sha256 header.s=fe-2eefaa527c header.b=YHpP689t;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=gT3pV35F;
	arc=none smtp.remote-ip=121.127.44.73
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A52606A32C
	for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 15:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68A52606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lineageos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.lineageos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lineageos.org header.i=@lineageos.org header.a=rsa-sha256 header.s=fe-2eefaa527c header.b=YHpP689t;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=gT3pV35F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lineageos.org;
 h=Cc: To: In-Reply-To: References: Message-Id: Content-Transfer-Encoding:
 Content-Type: MIME-Version: Subject: Date: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-2eefaa527c; t=1798300535;
 bh=+YY1vZbyMGkckPcHAXgMkDiT7DMr9V8z4+tsT3GZzeE=;
 b=YHpP689tq7PLCNud7l4kqI7TnTQiGgBvZCohTXZo4cjitwBC4Y/3/8LnY+/4bfTo4ueQ2Nqaa
 3IZIJ2JJ/9x8EVMBZVBvtI8ZDkZ7mEHUWHt7+8Zhro+8MyxrQHvAg4w8RNXBI1VTLxBhpILMMGK
 q4nCsQLFhJ1RkwPUE3jArXo=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Cc: To: In-Reply-To: References: Message-Id: Content-Transfer-Encoding:
 Content-Type: MIME-Version: Subject: Date: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1798300535;
 bh=+YY1vZbyMGkckPcHAXgMkDiT7DMr9V8z4+tsT3GZzeE=;
 b=gT3pV35FXssBdlmeRF2H2T/P48ds9lxPLmAdmJL6PdoTQ+iBzRAjsLLqrM8xsWyA7/2CIqzXv
 W1cCvcQUkNTViY2nnZUJuA6ZS6csdRCO8KNV9NTRok+xnkIXCteZ4L43Q/QfLZAB6Qymqc6xzmT
 1oeUjEQvl960RYjNMGtC5Oo=
CFBL-Feedback-ID: 6b2fe37665b735d5819236e7:9c09c2e6d452dc044a3fbdc067a5c9a7
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b2fe37665b735d5819236e7
X-Forward-Email-Sender: rfc822; niclimcy@lineageos.org,
 smtp.forwardemail.net, 121.127.44.73
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Nicholas Lim <niclimcy@lineageos.org>
Date: Sat, 26 Dec 2026 23:55:11 +0800
Subject: [PATCH 2/3] ARM: EXYNOS: Restore S5P_CENTRAL_SEQ_OPTION after
 suspend
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-i9100-suspend-v1-2-47d9e9d9a361@lineageos.org>
References: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>
In-Reply-To: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>
To: Russell King <linux@armlinux.org.uk>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 Nicholas Lim <niclimcy@lineageos.org>
X-Mailer: b4 0.14.3

Suspend sets S5P_CENTRAL_SEQ_OPTION to wait for CPU0 only and never
restores it. Coupled AFTR on Exynos4210 needs the boot value,
so after a suspend CPU1 resumes from AFTR into a corrupt context.

Save the register on suspend and restore it on resume.

Fixes: 712eddf70225 ("cpuidle: exynos: add coupled cpuidle support for exynos4210")
Signed-off-by: Nicholas Lim <niclimcy@lineageos.org>
---
Commit 865e8b76a04d ("ARM: EXYNOS: apply S5P_CENTRAL_SEQ_OPTION fix only when
necessary") describes the same lockup in the AFTR path.

In use on a Galaxy S II with a kernel based on the Android Common Kernel
(6.18.70). Only build-tested on mainline.
---
 arch/arm/mach-exynos/suspend.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm/mach-exynos/suspend.c b/arch/arm/mach-exynos/suspend.c
index 3510e98cd..afe1815e6 100644
--- a/arch/arm/mach-exynos/suspend.c
+++ b/arch/arm/mach-exynos/suspend.c
@@ -376,10 +376,14 @@ static void exynos5420_pm_prepare(void)
 }
 
 
+static u32 exynos_pm_seq_option;
+
 static int exynos_pm_suspend(void *data)
 {
 	exynos_pm_central_suspend();
 
+	exynos_pm_seq_option = pmu_raw_readl(S5P_CENTRAL_SEQ_OPTION);
+
 	/* Setting SEQ_OPTION register */
 	pmu_raw_writel(S5P_USE_STANDBY_WFI0 | S5P_USE_STANDBY_WFE0,
 		       S5P_CENTRAL_SEQ_OPTION);
@@ -423,6 +427,7 @@ static void exynos_pm_resume(void *data)
 		exynos_cpu_restore_register();
 
 early_wakeup:
+	pmu_raw_writel(exynos_pm_seq_option, S5P_CENTRAL_SEQ_OPTION);
 
 	/* Clear SLEEP mode set in INFORM1 */
 	pmu_raw_writel(0x0, S5P_INFORM1);

-- 
2.98.0

