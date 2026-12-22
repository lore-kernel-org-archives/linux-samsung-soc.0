Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955690;
	b=dn5+A538l/EV9JKovNGxdz6i1LgKT1mhJwHIG8K1n0xu4yuziMvMYTa8upuUjITGNVqs
	 SQIw3mbh7pBw69xUQEHimV0COSwBl6+pJ8H2xBN64BjkIDEKqzGLf+QjGreShwppzkOkz
	 Mk8NSstSgyBnA4HX8Fdenhzm/QOwMqxpo8nvzkY8o2c2zWugBtSEq8gBP7d+UkGccxnHM
	 +AC0gvaUP4Zh5bsmpYA7mk0Rl47XJLUhSPfIJjWWUHRMlfz8nCmIYhBeHuxkH79sIzHVP
	 Xoj33booDvRzPZACWjsA8wj6LqYVM048j5kwW/MY0s5Gf+oSKsM2sKkbjEnZC96TnDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
	b=dFJ992c/GEdD4OH3hHBMhgyQvHXh0Tc6y9hEXWZEAnzHqGyrK/PK7OqP5sJnJcwQ5Nok
	 CQh+x1fObo8E4tjmttEARhU74jj7fq/Oxy4b+RJeSh/m+j56n/kOF5ME3A4+LmwbT/2gn
	 kr3/dBnfYdhL0I9olfPgfSLyB2eL6prZHjxIA7dzXdzsKb4wKTwigmliNyz2QrXa68efy
	 MX6fYGN5cOQDpgksrEYsXrvnOdM5ILo6CYdJJ5+3XrJ2p8zyA2V8CT0d/COtnsq53u91c
	 oRVp0GK6BIevF2EMgxhlxfRIT2RJaUCX7HjPMHm95hDOkSBWXjWte69KRoth0N9SnSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmzP4daG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A899606A337
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 16:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A899606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmzP4daG
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-51972b23235so463001fac.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 08:08:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955689; cv=none;
        d=google.com; s=arc-20260327;
        b=VbnoSxOZw5am94b5jdGHSQe+HYlDwkZLfwIbT8TWFybpHcyr1ZrNjHN7FwV1zLNQM0
         6a7LmFyZrKUaEoY5/XQmcOGSyLLfqgxcqjq5B2jAXfKQ09nV1533/N3MH1j5qrr/NZED
         VlQFF3hXEKdTcYAac54fCFlTehtSpctPPTr/tTd9pGwCwUDNzaJc8qDO64YrCNM4Xfri
         bZv/OGPzGp7iXRJG/EQk6fbVq7nbXtk/erPVsGWyPE84UL6HliKBOD+09S+IjsNRU4Fk
         FpkIUH3+XmB1TSTsXRwWkxc9Po271V+NZU87g7Uz+p7Bf2qFP8OWF2fdnxpeRMdY4nRw
         E6tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
        fh=BzP0RESAB7yV0KndYp2kgQJOCk06LL7aNMjIvFOa6Bk=;
        b=hU92QLv8cfug2tlV5LLqO4wgVsrUAKqi1Ql4x8McmX7QBHOeLsW5SY2iV+bPqlY48W
         QSLMoCcXxgJtOFS4sy9mjosGf87j/iioAjLQePsGZl7i9QfMAePkRRclftKMUnoZLPqs
         zb+DUJiqtY6ve/og1oXlwRxkR31VLxC5PryVTtWupSCOxD+NRqMyYBtPSmOtY89y7LGV
         +U7cxovhyVLkscpSycW3yfzaQ9YJpatqDrnJVHXK1F3LQ9bWP38TvdhNPrisWLElNlDW
         jlBVNK22HRsWf07hvNdvlXGdzFImarTUHKOXNTqyUpV4A8+AOnmtjJe6Dk+sRNy/Y70x
         FzlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955689; x=1798560489; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
        b=pmzP4daGsKfBcUawc5flEmoEvonuM3/aNx10AP1jMtDQEOodHfP06S6mPgVJ9o/LyK
         vDgUi7SDbXN+ieW8xcVtgaVRS4DTveKdhZW3zYWW1KWuVbsdLeB62lP8eReOl95SbFwX
         dDYMeEF6hxoDZMUHqUoLf6tdVHTpTGidzWbrip/UFw/O5W6mTeWJno+kvUv1BeONHCz7
         j/ttgOUARmmFeXUbebPGrOE1j1uyGe8UW1o9ybcoAVu8dmi9WDUCy+tKNXVsuVnzipQq
         75qQFVI9wCICJc8dSaLGFd2ex8TtkF4Z3lvl1qaFjiq6InniU/5tpl2GvCm74bDk27R0
         lAxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955689; x=1798560489;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
        b=V9GxYte+UiFKbmZsRWhv5ZIr+C3zpy2a50iRAjvK1zLroyPv9stwggpBA2PaEczFXf
         fTRVO0spVuwGofMaP9Gw6NnJi+xyW6F+uykgSnmYwk4wjTZ87fMeZYOhzxXHD1msZSen
         ZfwSV5NPCkWE8/uqsjF2eVBYoEQp81Fz3Ij8MpuO/e8p5rLds8YJcQxLP1REiA8c6Bfn
         zZSht9kQfPmXOw9MfGehQdvacmcVQvCkzeLFPWuYTSge6gSGUA9yYfZKmt8Rs/3rlrEG
         /Jc9ZZQ/PPNPZw01J1VoeOF8qWFG70XCfxYkteivVtlZOcK7hSJuYJgywt62HdUsNvcD
         p4TA==
X-Forwarded-Encrypted: i=1; AL+hErFfWAQ1kA2NLTSuIV2L6dzZEJd+ESr7/adv0yviqREvH2ki0APeWK4dAjI2fwQzD7ZkwmvnunNlhJVSpQDdoe87cA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHUMYwg56GIvLfr5JFXRFgCqrWpbrcDaKjxrxir/8qxE1aWdvdF
	HwC1meg4OD/AM4PriiFOyPtYm2w0rrJjNPXr7lsC3QcoQlVFRrWba6BOCgCOV2hCIc8jL6WEgyD
	lnTbOzpcXSJ/rrHcX/8kDU1eVE634/4Y=
X-Gm-Gg: AZFdTZcutiPP1coeb9w3O8XF46wA+OfSObmuBgx4y9x8ShYq4SWj/c/V+YFDjk4u6g/
	BpoLHraYnoLqfVYoffHftjj9WmKlqQLkzZKlFKQGJ7aoqvogzGnBMrRQYeBB7LLHF2lNKZBx8YI
	oxhlAt7OdIPQd/gu6J3EwnTZF45lYByfcPEEib+YHyCRm+G8Nnd4QZYmV3wyxoDo8S97HX8bYER
	THFI/IWp7K6TUbcZz7s6TpU5WbG7jbby6vRKAB6BucyYvOZpaoVgzVmlm3wvpZeYQsBvzPCFOdV
	3gCy7dbRYxD2HeSWENkTJaPRAfBAdvjrstOVD0LlRPCAfwmWOBgw69jLYx6J/DpE8kBeKLPfq1U
	lU6GkWx/eGM6SJOaJ/azRt2hsNjlJS4ZWBnyt37DwdcyNYSyUlOC7Brde
X-Received: by 2002:a05:6870:5cc7:b0:519:8e28:1dee with SMTP id
 586e51a60fabf-51a71ae233dmr2222272fac.3.1797955689512; Tue, 22 Dec 2026
 08:08:09 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:08:08 -0800
In-Reply-To: <20261221-debonair-voracious-guppy-3f323f@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-1-98160fd7eabf@gmail.com> <20261221-debonair-voracious-guppy-3f323f@quoll>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:08:08 -0800
X-Gm-Features: Aa3M54oodZfcg-Bymlj7d9qYsrfYF2vNRkCkj38gfzrLZQGhm_KzvNIR6vj70OY
Message-ID: <CANiBRxf_CsJNT5==gTqA3hzzvgBR=RkFC_=iLC1UXVnu_y1n=w@mail.gmail.com>
Subject: Re: [PATCH v3 1/4] mfd: sec: Skip IRQ handling during sleep without
 an IRQ chip
To: krzk@kernel.org
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> This does not look like right commit. It did not touch the seq-irq file,
> no?

You're right that bf231e5febcf added the S2DOS05 device support
without changing sec-irq.c. I also got the no-IRQ path wrong in the
v4 commit message.

At that revision sec_irq_init() returned 0 when no IRQ was supplied.
The PM callbacks could then call disable_irq(0) and enable_irq(0).
With an IRQ supplied, S2DOS05 hit the default case and returned
-EINVAL. Only in that second case did ignoring the error matter.

> Honestly, also 360d15d6ef6f is not buggy I think because each device had
> an IRQ that time.

I went back to the tree at 360d15d6ef6f. The I2C buses were enabled
on Origen and SMDK5420, but neither the S5M8767 nor the S2MPS11 node
specified an interrupt [1][2]. irq_of_parse_and_map() returned 0 in
that case. sec_irq_init() accepted it, and the DT parser left wakeup
clear [3][4].

Before 360d15d6ef6f both calls were inside device_may_wakeup().
Moving them outside the check exposed IRQ 0 on these non-wakeup DT
paths. That's why I'd keep 360d15d6ef6f for this case and drop
bf231e5febcf. The hardware having an interrupt doesn't by itself
give the driver a mapped IRQ. This is from reading the code and
DTs. I haven't reproduced the suspend issue on a board.

In my held local v5 draft I kept Fixes: 360d15d6ef6f, dropped
bf231e5febcf, omitted child regmap IRQ resources when no IRQ domain
exists, tracked enable_irq_wake() success before calling
disable_irq_wake() on resume, and removed the three stale kernel-doc
entries in struct sec_pmic_dev.

[1] https://github.com/torvalds/linux/blob/360d15d6ef6f/arch/arm/boot/dts/exynos4412-origen.dts#L193-L206
[2] https://github.com/torvalds/linux/blob/360d15d6ef6f/arch/arm/boot/dts/exynos5420-smdk5420.dts#L161-L172
[3] https://github.com/torvalds/linux/blob/360d15d6ef6f/drivers/mfd/sec-irq.c#L350-L361
[4] https://github.com/torvalds/linux/blob/360d15d6ef6f/drivers/mfd/sec-core.c#L208-L225

Best regards,
Jiang Tianyou
