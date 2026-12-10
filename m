Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896554;
	b=eVuaIXZT0YNyHu4zVK4iems/+oB9ZB8ncBhzna05M8pjVj+ViIPKWH4gzvzWgtyOZkKJ
	 PN9OUUI9wCI+wyYK7UIwokv6p6SFoiFTIVwR8vhjhdwS8c6dfjnuN8xrbLof60Rg5WPD5
	 3aC6dGFStk7XqDf988uU4nr6yyxJ2Ehgkqih2RXfqpRavOyyUZmnLh8seWoSFqNQnxQ0E
	 0Whb2e8+lUNPHYJT2Zz9FBuxjxt/pGxyFnXE1JoxclqTGKMAoc+9POtmk4/hi/2iqeY2i
	 6SOyTpue0yLXjU2VLcRPq4FP7qMhOzcFRt76jMunIvb07O5Lg53nUJ06MTBpgejixyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896554;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=DAjiccdIaBEb4aXNmtnKIR5Blmu14sCBpGYnbaZf27o=;
	b=1Iqd8gNoUhfgBfZfAgcHNEn2Sbrv+YQ8zLUbKoPkxfTtSQs/3doE+XOyofRn3vIJH+JD
	 uK0l6VZP9KCbj+8iXd9JD5Kvba+NYZcMZTu+XQXC1sFpO1C/wDRQvviH/jPIzsaFKAevX
	 aa5WVwF9kaZEhSxZB6eLJv/nSPqrfh72bCLDZMbtfgDed4SWcSO1KAukQQifWrVmUpGm+
	 C92L23aD9hPZz8vYvYYvlxEcid7l43oChyfFG1zQTNL33FuYgb2mIqwlHNtCdyohx7U9a
	 +NeU2lH/yab8xyPDegub43rLy2fKlWfF4pfrzhxnTSjj0StnlQBRemvKEQMi87DWHnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=OrVciWOR;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD89606A31A
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 09:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=OrVciWOR
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261210095545euoutp01543939d105bc5641927b06130c164aad~v2_Ne6AuO2023120231euoutp01S
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 09:55:45 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261210095545euoutp01543939d105bc5641927b06130c164aad~v2_Ne6AuO2023120231euoutp01S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796896545;
	bh=DAjiccdIaBEb4aXNmtnKIR5Blmu14sCBpGYnbaZf27o=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=OrVciWORwI6TfUF9ao7l8pt22BCcSugOoTUgXpRPWmh3BZBpuY/uToSVKxgvvKAi7
	 EKh+HfZKyrlbF5vrpLZAUaJmL11Ffx4hQlXF5nBOP9GpGaIV0dnXmWYUfEG8zt6E//
	 ZBE+AxU35ngyG4VaxLlnMv+jnptlFJxuCPZF2UaE=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261210095545eucas1p1d8df0df8dd97cd8415a0d96f1bbb912d~v2_NOZ1HY3052730527eucas1p1o;
	Thu, 10 Dec 2026 09:55:45 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261210095544eusmtip1dd0172a0e6a8c476313643c73666008e~v2_Mdyy2u0737307373eusmtip1K;
	Thu, 10 Dec 2026 09:55:44 +0000 (GMT)
Message-ID: <c6dd0b4d-555b-4ef5-8ebc-9f4ed5df4cce@samsung.com>
Date: Thu, 10 Dec 2026 10:55:44 +0100
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH v4 0/4] Fix long-standing issues in legacy
 exynos-cpuidle driver
To: Lukasz Luba <lukasz.luba@arm.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin
	<peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, Daniel
	Lezcano <daniel.lezcano@kernel.org>, linux-pm@vger.kernel.org, "Rafael J.
 Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Frederic Weisbecker
	<frederic@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>, linux-samsung-soc@vger.kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <1aeb3696-49cf-4ad4-b94c-c3cb9cd57576@arm.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261210095545eucas1p1d8df0df8dd97cd8415a0d96f1bbb912d
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209115316eucas1p17802b5930d58b3d7ed02afba3ba86aef
X-EPHeader: CA
X-CMS-RootMailID: 20261209115316eucas1p17802b5930d58b3d7ed02afba3ba86aef
References: <CGME20261209115316eucas1p17802b5930d58b3d7ed02afba3ba86aef@eucas1p1.samsung.com>
	<20261209115304.2507207-1-m.szyprowski@samsung.com>
	<1aeb3696-49cf-4ad4-b94c-c3cb9cd57576@arm.com>

On 10.12.2026 10:11, Lukasz Luba wrote:
> On 12/9/26 11:52, Marek Szyprowski wrote:
>> I had some spare LLM tokens to burn, so I decided to investigate the
>> long-standing issues in the legacy Exynos CPU-idle code. This patchset
>> is a result of that. Most issues were related to the Exynos AFTR (ARM
>> Off, Top Running) handling. They lead to random memory corruption,
>> crashes and RCU warnings on Exynos3250, Exynos4210, Exynos4212/4412 and
>> Exynos5250 based boards. They show up mainly in CPU-idle stress tests,
>> in CPU hotplug tests and after a system suspend/resume cycle.
>>
>> Patch #1 fixes the coupled AFTR mode (Exynos3250 and Exynos4210). The
>> CPU1 was powered down while its data cache and SMP coherency were still
>> enabled, so dirty cache lines migrated to it were lost.
>>
>> Patch #2 restores the ARM_CORE_OPTION registers of the secondary CPUs after
>> system suspend on Exynos4210. Without this the coupled AFTR mode stops
>> working after resume.
>>
>> Patch #3 fixes the non-coupled AFTR mode (Exynos4212, Exynos4412 and
>> Exynos5250). Checking num_online_cpus() is not enough to know that the
>> other cores are really powered down during CPU hotplug, so the patch checks
>> their power state in the PMU before entering AFTR.
>>
>> Patch #4 fixes the 'RCU not watching' warnings. These have been triggered
>> since cpu_pm_enter()/cpu_pm_exit() stopped handling RCU on their own. The
>> patch marks the AFTR states with CPUIDLE_FLAG_RCU_IDLE and calls
>> ct_cpuidle_enter()/ct_cpuidle_exit() only around cpu_suspend().
>>
>> The patches are ordered to ease backporting to the stable kernels.
>> Patches #1-#3 fix issues that go back to v4.4 and don't depend on the
>> RCU idle rework, so they apply to all the maintained stable trees. Patch
>> #4 fixes an issue introduced in v6.3, so it comes last and is needed
>> only in v6.3+ trees.
>>
>> Note: these patches have been developed with the help of an LLM-based
>> coding assistant under author's supervision. All of them have been
>> reviewed and tested on real hardware: Trats (Exynos4210), Trats2
>> (Exynos4412), Rinato (Exynos3250) and Snow (Exynos5250).
>
> Would that also fix my Exynos5422 devboard or that SoC is not affected?
> I would give it a try in such case.
Exynos5422 (with big-LITTLE cores) uses different code paths and is not
affected by any change in exynos-cpuidle, which is used on legacy SoCs
with uniform cores.


Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

