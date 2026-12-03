Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323699;
	b=hkTSBdDttagoU8Q1AUh48/omZaYYGutSqDKA2ZcsqAUt8KjL41E/Ytn5RAHugAvv8ll5
	 GI0O5SvjHLiCZZ46lfuhgf5yOAJmpq6ClHSDlQjWqs983dTaPp25MNTsbmkmsB16fGArz
	 4se1oxgY+uaABJtbQKbGmJKhcgFVT6f7h1OKamfa6yOh4z8PNzg9Y3A7A2kn5GtSiN06T
	 jYWPRPRPm7y9Qepel6Cy5FZ1Hc4jr47BPivqshztRLZnwbwOPW0kxjAPzWIu2y60AvuNk
	 yeX/nQWvGLUGSOW/9Qw+fjIFpr7lsXddMwUmTBn9AxKu6V9hwdXxXX/qqY8BeWI7rIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323699;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=WjigSKNDfPZCmQVoh4vzcKNZ59ve91gwYc006t4tIbs=;
	b=J6q6LGqHGyRZUZPg0PHhaS0Ci7wCJzUzer7fD/LVfx3rbPzG8jgcubmytuKmI76Vq4wq
	 UxamTV4ODnSh6hbmXNXMtRI3EmeIFEQmmrg35jJtwv6xU/w4dNQYDhHjxy+xy7gdi/1fH
	 BwDROoeFUpH1LD4pDcfP/ruXpaCvkGrhynxdiy3ySIJqbuCD7NHnKYcKxuvzXqG5Na1VW
	 0+YGLfjJOR+a7kvw2YAl8K7crBWBlxTEhewvMJpMtUTdTBbdeRxzZRks+F4ySLzocevZK
	 2+TEIvusFO3yMxuBQDcBVmEWVeEz+5UvsXtdnXxTT/ehrvcriSqun7K7tVR5kISYozQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=hgN6wcab;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA65E606A32D
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 18:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA65E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=hgN6wcab
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261203184817euoutp028551306deb941c3e4962c43dcc612be7~t0uKluwZI1398913989euoutp02Q
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 18:48:17 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261203184817euoutp028551306deb941c3e4962c43dcc612be7~t0uKluwZI1398913989euoutp02Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796323697;
	bh=WjigSKNDfPZCmQVoh4vzcKNZ59ve91gwYc006t4tIbs=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=hgN6wcabtoMDKgoQRrpgj4++gCCC1zDZdN7gPdti8/o9n7xIpR37K4gVqR6TmOT9U
	 j6E7OCAZ8TmvsXdfHeg36ytVwa0FE/JWrJebbuL11BDbCaftPdU7qgI1iaIK8vCVwP
	 2qkFDF6u29FLJ+juXSRQijF9VT6TvaQEhmjntFHw=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261203184816eucas1p2b323dae03e6061568353437b8ad74ae7~t0uJbwEnA1353113531eucas1p2h;
	Thu,  3 Dec 2026 18:48:16 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261203184815eusmtip2ab05481cec53d4a3acb7a7554b355513~t0uIj7djx0801308013eusmtip2x;
	Thu,  3 Dec 2026 18:48:15 +0000 (GMT)
Message-ID: <533fee1e-7bf2-468b-a28d-c81b4c15b5d7@samsung.com>
Date: Thu, 3 Dec 2026 19:48:14 +0100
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
Subject: Re: [PATCH 3/4] ARM: exynos: Enter AFTR only when other cores are
 powered down
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org, Peter
	Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>, "Rafael J. Wysocki"
	<rafael@kernel.org>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, Ingo
	Molnar <mingo@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <179631088121.143244.7283401222884049499.b4-review@b4>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261203184816eucas1p2b323dae03e6061568353437b8ad74ae7
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202121620eucas1p2c27daa17645e6c6007197b065e2ba445
X-EPHeader: CA
X-CMS-RootMailID: 20261202121620eucas1p2c27daa17645e6c6007197b065e2ba445
References: <20261202121441.1707512-1-m.szyprowski@samsung.com>
	<CGME20261202121620eucas1p2c27daa17645e6c6007197b065e2ba445@eucas1p2.samsung.com>
	<20261202121441.1707512-4-m.szyprowski@samsung.com>
	<179631088121.143244.7283401222884049499.b4-review@b4>

On 03.12.2026 16:14, Krzysztof Kozlowski wrote:
>>  	cpu_pm_enter();
>>  
>>  	if (soc_is_exynos3250())
>> @@ -182,6 +210,8 @@ void exynos_enter_aftr(void)
>>  		exynos_clear_boot_flag(cpuid, C2_STATE);
>>  
>>  	cpu_pm_exit();
>> +
>> +	return 0;
>>  }
>>  
>>  #if defined(CONFIG_SMP) && defined(CONFIG_ARM_EXYNOS_CPUIDLE)
> https://protect2.fireeye.com/v1/url?k=eef5c689-8f7ed3ba-eef44dc6-000babff9bb7-6eeab9f1c76ae050&q=1&e=8932696b-752d-41be-88a6-5fabed095165&u=https%3A%2F%2Fsashiko.dev%2F%23%2Fmessage%2F20261202121441.1707512-4-m.szyprowski%40samsung.com
>
> Does the Sashiko report look reasonable?
Sashiko is right, this issue can be easily fixed by propagating return value
from exynos_enter_aftr() to exynos_cpu0_enter_aftr(). I will send v2 in a few 
minutes.

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

