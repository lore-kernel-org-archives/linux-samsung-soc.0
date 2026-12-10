Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874902;
	b=IEPWDJb2n/u6xbqxA5uNZRl1ZQJmDvHQyV7UfxdnsEZvpIwVHSssibc9n1dPP3vC467x
	 lnpFtndWIm8QyDB4FLvjU+Vv9Sllu3yxdCLP60zbWMClzfBALOHivosdVZTgOTDcq+V4v
	 EQxOE45G/1jfu2xssEODhIrdc2rTpsBp1xvWp6fUre1KD8taO+btYyzHeNDFdUtRqre33
	 ZCc5dXId9p9RxbdRsfxGaVXS5zX41sKPPOTxPs3MM9yDJQPB82fc7mf/AfDZkhKVODIpk
	 Kel942/5O+ZoGessHNQewjsjHjqjn9KEch138J05hmydfsxjqP1uu8PZpOAb1hjt69g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=RVnwd3U7phxgt71TN2mvKlqPbjz21o7slweFZImCUcs=;
	b=KmolkC55z2mPAer1LS9lbiur3Y++W6A8TJJsMzpizaKKqQ4qEyotlseq0kAEkjY+ZiOC
	 muYec4AJMp69GVR7k6H4ZgwhG55ARgAoReiXIfpyzL0P5P4O1RsI+oR7Noo/D8otsm1pH
	 EABflxLWWdCX6HRnPyas2PRyIqOc1OZ8YVZERl4vqxuBGm1ffowoHYTCcF/Zgod/64N6W
	 wDe0d4KLJ8hRz1HqRiOoBujyYr+SBlQmfbtqiAxtm7GLx4JgoZvV/YXZ7vwIGI20fpfZA
	 BWFWN1fyhnLBfMV5YwbX623f+MVEcPexFKuyWZLS5E7a8ypXorEb8lQsGFRjvtIxpcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HrkbsYou;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A806C606A32D
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 03:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A806C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HrkbsYou
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso84502f8f.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 09 Dec 2026 19:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796874900; x=1797479700; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RVnwd3U7phxgt71TN2mvKlqPbjz21o7slweFZImCUcs=;
        b=HrkbsYouR+p2roztRPGiKwBX+XW+0CRlodMjK/k233Tk74gTNZOeY/WsMLETVT4X47
         JvQ3HrIbzr6MKMQ4a0VvyuYdO+Alu/8XqhXRbQstkLIP4T4ZNlmegReh4cnbStkxbfXw
         pOmWxwDFIlhXMcVCgmTRig8tTVAtOzPblw0Xk2NDaHcOOVS6hdKEVE4LGWM7gQ9UGZ5I
         3PdvAOlI3Nb8akytaDu7VchIO59v3cGVXBHPptUbuNId88jLjXfYySs/XtgiVQ/cG0Ap
         jKNIIQxra2dMa4dXOdAf8K8Z1vL9xFyWcrbAOlJfe33Xz8+jO2qWWN9ddDtbd3Q/k1cR
         tTaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874900; x=1797479700;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVnwd3U7phxgt71TN2mvKlqPbjz21o7slweFZImCUcs=;
        b=vqqGLoWmCaISr32zu8/wgXIEeiKargOSV+cFu6gBY5C3ZWymlcvNXL8xCwcW3TPq9d
         yySkKtUvuMHCoFBwWl74jItNaWMbJnDDGOY7Jtz9kGLpGpIacMSC1Y16LV4ygelalMbD
         DjQJy2wDC0xhpqLaPgehstzZHcQMCdNzZjObqr6dZ8m1XkMkTY3wJfte0q3HxAAot3tt
         9QJ9YLTR+z1xf+0r4P1QNhEJWmgQFAK3EvNZ/emJOPMeYH91+Y/QDUnTBu2R7vPoBoz5
         FajNH8fC8n7v1v7xj/n48i5PBd5YIzYcYhPiXQHbVifM6c9llopoPWzLZ5PioXKjf7X4
         ZQCA==
X-Forwarded-Encrypted: i=1; AL+hErEQjLzZ9zD/+vDbZP6OHpPuuOrrtjhGlPtwgA0Eus/R7H0fCiVpVEH1azs7YvGsDQCKipC8KkQ6+ZQGjLkqUVoLWQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEjov8xBMUWbjEiGWpMp98Ws65Py7gcZ5NXjrfTml+1tNRr6LE7
	5CzLyzNt5xGDrjZP1UYwABx4vbO7/sSvR6a6OPU5yY4PeS0kICesd6clSsh1B77aMM4=
X-Gm-Gg: AZFdTZfqbW/1WJMnemOi85FJe9CRKCFhkewhc22BArE/DhUhLd7apBlq+6xGTFXE+Xn
	lEcjl+uX1QAqWH0YoS909lC6WJoqSliRR1g9tulD9mzevJN3aInH7ap6iQangvvOIsr0dzrbouz
	wJvNcneVpKpPbrhDdKOA60blXpMFMMhGBovACbDCTYHpyn64MYearuWiwzEPGTxUmdKkx/pto+h
	KnR6nt6PdMtdYpjke7WUwoLfUL2YhQC3OffO9jLySOtHo429KhKIwUXECApw26mE0pfyDlmPGyO
	CDk01dqmrYSMJOzD21yCI/zpCwZ+WokHkrxR9RNI+A9XOJDmVgGEz4EJ8i6dFTjjsYgDdEnCw6J
	PAaZ32QDSUK9gS8XvOj+kRP7HZKtCt4df2XeWTXM8FqvajqqlPheX1Mgzq0/ht8PAog0TuGN/7x
	0f1v6c6HitrDuxFFYjl4k7DWNZWNO1M24n6zsLgBJIalrrQ8xSP3n8VWr7fDtKdVb6HYW+fBs8d
	tewWGpvomGQKi2r9VwcNg34DdJ5LA/L7/oMcqb4shFkLeI1hgZ6YLg1F2/LNTqgxpqnemUxboBX
	XW5Yud6tFrgbOsGYKKjG6EAwusf9DJSIw6FEHC+GEeI8B1ASrdKPdqBUOzlu24VqHTEPuoCPzh5
	7qwMTq0KtdPxolcTxk3ls6YSIetkNRHxergWTp+Vr5wHncX/816LlYirEvdNJiLSYYSlDLPLC2g
	hKRyn+4OGck1jEIqJbWXi6X0qag1qmV5H5HTX6mtrF
X-Received: by 2002:a05:6000:61e:b0:4b7:70aa:4553 with SMTP id ffacd0b85a97d-4e04737be0amr8815606f8f.38.1796874899884;
        Wed, 09 Dec 2026 19:54:59 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm10434689f8f.52.2026.12.09.19.54.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 19:54:58 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 03:54:57 +0000
Message-Id: <DNGQZNYGQFTZ.22P4JMZZHCQ8M@linaro.org>
Subject: Re: [PATCH RFC 1/2] clk: add CLK_GET_RATE_RECALC_ANCESTORS flag
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: "Jerome Brunet" <jbrunet@baylibre.com>, "Tudor Ambarus"
 <tudor.ambarus@linaro.org>
Cc: "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney"
 <bmasney+clk@redhat.com>, "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Krzysztof Kozlowski" <krzk@kernel.org>, "Sylwester Nawrocki"
 <s.nawrocki@samsung.com>, "Chanwoo Choi" <cw00.choi@samsung.com>, "Peter
 Griffin" <peter.griffin@linaro.org>, "Alim Akhtar"
 <alim.akhtar@samsung.com>, "Sam Protsenko" <joe.skb7@gmail.com>, "Thomas
 Turner" <tturner@lineageos.org>, <linux-clk@vger.kernel.org>,
 <linux-samsung-soc@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261206-e850_acpm_clks_unstale-v1-0-3eda94959b0b@linaro.org>
 <20261206-e850_acpm_clks_unstale-v1-1-3eda94959b0b@linaro.org>
 <179682995558.3916230.5696101536391650779.b4-review@b4>
In-Reply-To: <179682995558.3916230.5696101536391650779.b4-review@b4>

On Wed Dec 9, 2026 at 3:25 PM GMT, Jerome Brunet wrote:
>> Some clocks sit at the bottom of a chain of PLLs, muxes and dividers tha=
t
>> can be reprogrammed without the clock framework knowing about it. On
>> Exynos850, for example, the ACPM firmware reprograms the CPU cluster PLL=
s
>> on DVFS requests, and potentially on thermal frequency scaling events.
>> ACPM controls different clocks; DVFS clocks is the main usage at this
>> point.
>
> Yes, but working behind the framework's back and expecting it to keep
> up just can't work. The framework computes and caches rates from a
> topology it assumes it owns. The flags that bend that rule are
> workarounds, not a model to extend.
>
> We are receiving more and more (AI assisted) core changes and, TBH, we
> are not very keen on taking them. This adds complexity to something
> already complex, to work around something the driver should not really
> have done.

The flag idea originated during discussions between humans.
AI helped, especially with noticing missing tests and implementing them.


> For now, I'd rather clean up the framework and remove flags like
> CLK_RECALC_NEW_RATES. It is another Samsung specific flag, born from the
> same problem: the cpuclk notifiers rewrite the dividers behind the
> framework's back, so the core has to recompute the new rates after them.
>
> On Exynos850, which side actually owns CPU DVFS: ACPM or the cpuclk
> notifiers in CMU_CPUCL0? Both reprogram the same PLL. If it is ACPM, the
> notifier path should probably go for 850 rather than live alongside it.
> For the stale rate itself, I'd rather see the ACPM clocks as opaque
> firmware endpoints, without the CMU parent, or the firmware reporting the
> rate, than a new core flag.

AFAIK both Linux and APM (with ACPM firmware) have access to hw registers
including CMU blocks. From a design point of view, it is the ACPM that
should be the final arbiter/controller since it can receive requests from
different software entities about the same hw blocks or maybe act on its
own.

clk-exynos850.c currently does register exynos850_cpuclk notifiers
(CPUCLK_LAYOUT_E850_CL0/CL1), which were added before ACPM support existed.
Once Exynos850 switches CPU DVFS to ACPM, these CMU cpuclk notifier paths
should not be used alongside ACPM (we may need to keep existing DT clock
ids valid if older DTBs reference them, needs to be checked).

We wish that ACPM had both set_rate and get_rate commands implemented but
it looks like it is not the case, at least for Exynos850, though might be
the case for other SoCs. So we don't have working get_rate from ACPM;
get_rate responds with rate =3D 0.
That's why there is CMU parent and this RFC to create a workaround.
We also tried caching rates but ACPM maintainer wants to see what
downstream implementation does for "get_rate".

> Samsung could definitely help there by moving the DVFS code out of the
> clock notifiers into a proper cpufreq driver. That can be done with an
> auxiliary driver, to keep the DT ABI stable. This concerns the
> Exynos850 cpuclk code too. That would help us tackle the framework
> problems, and eventually maybe give us some wiggle room to consider
> driver-specific workarounds. Right now, it would be more debt that
> gets in the way.


If a new flag a no-go at this point then we left with the following
options:

1. Caching rate.
We can do one-time CMU clocks rate read during probe/init and not
register ACPM clocks as childs of CMU clocks.

2. Basically implement what downstream does, read one or a couple of CMU
registers and find a match in a pre-defined set of values and get PLL rate
from that table.
For most ACPM clock we will need a table with PLL rates and set of hw regs
to execute that.

Do you or Tudor have a preference between 1 and 2?

Thanks,
Alexey

