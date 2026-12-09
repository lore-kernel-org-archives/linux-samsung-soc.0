Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814684;
	b=LzvFbXNHbxsvDYiivqi8V6GdR1I6IiVUZ9wxVNUzX2rJs703MVDdIINJwvr18W7b+Ubh
	 frBMoVSYj8MHqkPeXZLbltBmwRYq9OTT/xNWv9iAjiQdc7z1OJgq59BaAhZDssrMCr2TF
	 SCCYGiFv4AcM01jwtBpoPIuz47ZtwZf4jcu0EmVa4wiHGnMWjpNA7BBvN1V/Mp+Eh5Hkz
	 zKggsXcez6mumg2QHXRVMqXz998g7IS2BuA0g4lrcAlN7vtvXyxtC/LJ2vSF57khQBl//
	 GuDVJ+nojpBrxpdQ9mE52Eo+xX3HFvIuNnhRbhNVPmclKQB3pmWfDFk2Qei5Xh7jUpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814684;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=2P5vnDcbK9CnqY0IUBQJY1Zi3hO0obprg5OwH8sskko=;
	b=2mNMmdONn6kV9ptb4EjmdFcW6adStXDt5/GC4pocik91Ven7LKubkkQexQ/Z/AZkRl7c
	 u1bEST/V4dUZdtNHcMgOjli+awfgxcTxnQ6l9ZUsG/GPlBT/RRXf+11ObuNXbfFQ/1vKd
	 1cSCs5+0NRecQkC8Fd15ihr4ewmGNZhu4uKHwXJLPTZrY083y6lpKXcyLBBpwNGgBZ1ED
	 T0Ri/Q8RaZQt93SaYxEQTZE7do+gvwBH/9O7PrpcXGKaCmcBRQ5mc1oYIn2/wngtEwLoZ
	 6zGWpF03j3QyWAEAyFCIr+C4QR+FFZb7JHg8SGM1IwImIUtDNvAGSWeOS2IXiJBZ1Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=s5bhEnYd;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27EB606A31D
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 11:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F27EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=s5bhEnYd
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261209111114euoutp02e42e742097f5c5e4ea6e7ed6974ac219~vkW0_mU_j3095330953euoutp02a
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 11:11:14 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261209111114euoutp02e42e742097f5c5e4ea6e7ed6974ac219~vkW0_mU_j3095330953euoutp02a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796814674;
	bh=2P5vnDcbK9CnqY0IUBQJY1Zi3hO0obprg5OwH8sskko=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=s5bhEnYd3lLnHsYOTz5MlNji5gpWWpFAvHPuZQZ2+Wx2FG4WAhkYzPBykG4n/LK/E
	 rMohIixKfowIn/2QI2fytKj7OZVNMC03SFYgCghVTP7pWyOKvNQrtcdYmM67mefCgr
	 ByDtGG+RMCdgZme7uTKT29vV2w2SHjyCK3+A//Ro=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261209111113eucas1p207888907bf05596c6ab6ff483431294b~vkW0Rc8E30180401804eucas1p2x;
	Wed,  9 Dec 2026 11:11:13 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261209111112eusmtip22c2f16b24723debab60c50a33c36860c~vkWzMfroU0212802128eusmtip2g;
	Wed,  9 Dec 2026 11:11:12 +0000 (GMT)
Message-ID: <ad68f24a-6708-46d5-9ac6-976780b0b286@samsung.com>
Date: Wed, 9 Dec 2026 12:11:12 +0100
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
Subject: Re: [PATCH v3 1/4] ARM: exynos: Exit coherency before powering down
 CPU1 in coupled AFTR
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org, Peter
	Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>, "Rafael J. Wysocki"
	<rafael@kernel.org>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, Ingo
	Molnar <mingo@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, Ulf
	Hansson <ulfh@kernel.org>, Peter Zijlstra <peterz@infradead.org>
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <179680977840.66300.11775802871457648715.b4-review@b4>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261209111113eucas1p207888907bf05596c6ab6ff483431294b
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261204111730eucas1p221e55a40b55c52e499a56eb1d7a9a013
X-EPHeader: CA
X-CMS-RootMailID: 20261204111730eucas1p221e55a40b55c52e499a56eb1d7a9a013
References: <20261204111722.1354682-1-m.szyprowski@samsung.com>
	<CGME20261204111730eucas1p221e55a40b55c52e499a56eb1d7a9a013@eucas1p2.samsung.com>
	<20261204111722.1354682-2-m.szyprowski@samsung.com>
	<179680977840.66300.11775802871457648715.b4-review@b4>

On 09.12.2026 10:49, Krzysztof Kozlowski wrote:
>>  static int exynos_wfi_finisher(unsigned long flags)
>>  {
>> +	unsigned int v;
>> +
>> +	/*
>> +	 * Disable D-cache and exit coherency before powering down, otherwise
>> +	 * dirty cache lines migrated from the other cpu might get lost.
>> +	 */
>>  	if (soc_is_exynos3250())
>> -		flush_cache_all();
>> -	cpu_do_idle();
>> +		v7_exit_coherency_flush(all);
>> +	else
>> +		v7_exit_coherency_flush(louis);
>> +
>> +	/*
>> +	 * No memory access is allowed until the D-cache is enabled again,
>> +	 * so don't use cpu_do_idle(), which goes through cpu_vtable on
>> +	 * CONFIG_BIG_LITTLE kernels.
>> +	 */
>> +	wfi();
> Hey Marek,
>
> Did you have time to look at Sashiko reports:
> https://protect2.fireeye.com/v1/url?k=497514ff-289c3989-49749fb0-000babff9879-68aeaca482b7b6e8&q=1&e=d8ca6a4a-bae7-477b-805c-6e2c3c5e5ef0&u=https%3A%2F%2Fsashiko.dev%2F%23%2Fmessage%2F20261204111722.1354682-2-m.szyprowski%40samsung.com
> ?
>
> The one here - "Can compiler instrumentation insert memory accesses
> between..." looks like pre-existing issue, right?
Yes, this is preexisting issue, also present in exynos hotplug and mcpm code
paths. I will fix the part related to cpuidle in v4 and send separate patchet
fixing the remaining paths.

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

