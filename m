Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829963;
	b=IwHP8m6euJBFqq+EEwInual90oODTRwKdMvrg3uH46kFFgVLNeYdukp5z9RVJIIuxuhd
	 C7KXU/w6dN5rzL5WFWEhHr3niUueHYoS2+nKsJsa3Y/B+KV9DayS79564bHI3SsFlQQJR
	 2jJZkjQhfdtoZ3o8lXGVNCnnFLC7xlke4V7TRWWLPPxyCYiWwjLvb1spevrbMt/HVTjc7
	 UDcmlFuxK6bcN9LTpdx3BlsXrM3Uz3zG8CyGwOvHNWKDTJfVp7kYGMa57nwj3PTYofHrH
	 1/a76fOrLzS2WcOuOUSbAyuyLKqKCB9qpel5NJ5kFTFFv57haKl6g79fADA95usm1+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=HPx/bnsUwWzEsD50paK5pzkml9jAnb6k8kfMf18UDc0=;
	b=ANQqJ8SgG3dCDycRI5ozKyqFprOqe6XSkLpnMC9AhVKyxcfFAKxKCk2wWchErfNHfEVy
	 n7QKHsvzba1r/ZhsXAZxCNfv+o/DVVztj0ime3L2YpM0bnMoKg0TYsCZvOUhUz2yqe7QE
	 g/BQcmLgIsgvT0YiYGfrdfq2N+sZljDUE7yT6usbzAL2VPi/EyToT++zjlD8TWvwt1ic+
	 s6LZGR8S0Fy4uIsX+fQoqTUeN9GlW/0IgUCkIfNmtmmqGQZA7GHfMAtBqo1MpXnBvoj2t
	 iaWKtmSIFsMFAnwy9o6oIe/tnMxPIIYyZSpk3e3Z+Ogu2WtcvfvjrANEB9s4x3WrV+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Y3Z7EB00;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F82F606A681
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 15:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F82F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Y3Z7EB00
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so784759f8f.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 09 Dec 2026 07:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796829959; x=1797434759; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HPx/bnsUwWzEsD50paK5pzkml9jAnb6k8kfMf18UDc0=;
        b=Y3Z7EB002MNIhr4+vmBrO+6eRStxGaX7a1SgOtSa+sRUtLJKcdFrbJvRbr0RdwJDwm
         3iif5nIBkCJ0e/6g3AWEYdy59rjlSXcrVtsTiCMJMWu8Eib+8r7BF1OLFR1bPO8VnBj9
         Cag7J4XXBpvuXQ5HX/d4ubo6txNsyzqns02oJ231JFwdmFDbuSacgnvCVB+4RwaLRYKa
         ZtNHlVSACQweQKwYubjcMMMyO1NLksIu0d8sI6+tkDUSEqlOb+hqCd019D7Gc0dW6WBu
         XiPwT1/hBV4ZuadIMYGhiAvMslfU328dRBNvNMgWWJmMINXF6Sc0RVAmiidZ+WDGo1x4
         V0dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829959; x=1797434759;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HPx/bnsUwWzEsD50paK5pzkml9jAnb6k8kfMf18UDc0=;
        b=QzS2Q14O2HjjZ00W0IoX+fBekXFT1DQCZixngpMxeoG+7JmYbDKEr+Z3Sr9QqaQMlR
         gV7/I3+5WoAzpLWHPt9P65TKhhAzVX/JUCwSGCD/pPEPF9iGhTaz1AeAY5gUNJA7EGO5
         o8LW3nFNx715ZhVgjpT/E8Cnmel9A6xrjQoDC41xP6Kb4Zi/0XV7bm5Rvnl59UvqJmsA
         PzaKcGVI8dQj/rcyIJ03ZN4twx5uYDQuakW92C/f7kdlyR6XgaFl2VqVX7qUH50VBoC2
         Pto/vZib9D1UypsXXBMskYWDY6zFBX+YGeI0tYN7IATO8fz35aqWncSp0a+07ov25X4A
         wX4g==
X-Forwarded-Encrypted: i=1; AL+hErGNYa2Wne62oWnTqoWc2WB0GnBHXbw4d3DyhQUiBYBW7VgHQAnuS4qfiLhDtp+aT9Wh1G1/Xm2tid89uJEKlYA4jw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7zvb0TwtzU68WcigSto7EqP+/UTd+Q7XwIHeNNGGhmE/fx5f6
	oU3Z48LEWvjC/iiLzgOUaBmdOl0BN84nt0Vdd6si4MEVUPy+iReprHaD0EORDN9J5ww=
X-Gm-Gg: AZFdTZfsgY0IIwwEjywDRsx2/Q68To/+qyRfZRH+EGJyBaStO56WtowH1OBRxHqFjlf
	Ga+kZ8M4VrSpmAarBKAuoxYenZYmJRiFwPX+N6pIyxgizay/o7IMZBLoWQ/yT7Q8ypqL3nq9Y/x
	LILByNBPafOzrfm5GNpv/bFqbdSsVKfVgtrWpQOjAaVjcilR2mRmITJ4+djUTB+HbGD8HoUkSC2
	nx5RW32tk3DYsEBGid2MTwLeP4/va2ckAe03mnMqOQIlASaopYCnCKFnMtEUp3qV/hpbcHIt1J5
	nFl4DJaN+O1XjJkVV0fUaAjrpIZ+jeVlX++bOlvPRFz3P25AEUvK0vNh6fYzFBkTTuQzpXrPOAo
	i+MDn3kcEMuUvd9Bki2lurCeN/xWQpCynG98jnxu9n4p+nvlLcUO4aHmH9AfAXB0gd3M5TItt3N
	s/D2WiQxBjw6ucucQTVa0SNT5PCnb593W71PEGvxnSfJsy/kY3P7HIZijvbh2QnuTbXc2DdbNQO
	hmwMCJIMjj+gL1MPOvjVEGlPR3YVb0I7XpgaxEH8he5DDTmWWzBdLiYOMRfIWj8bICKV1xd962/
	41pd5oux8PMtcmnJs3BnHeMh7A39ZwSrKYnymejhRRGeUWX4
X-Received: by 2002:a05:6000:b88:b0:4aa:d196:f325 with SMTP id ffacd0b85a97d-4e04a26a0f3mr4360451f8f.40.1796829958851;
        Wed, 09 Dec 2026 07:25:58 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e19604d2e6sm369380f8f.23.2026.12.09.07.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:25:58 -0800 (PST)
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
Subject: Re: [PATCH RFC 1/2] clk: add CLK_GET_RATE_RECALC_ANCESTORS flag
From: Jerome Brunet <jbrunet@baylibre.com>
To: Alexey Klimov <alexey.klimov@linaro.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Sam Protsenko <joe.skb7@gmail.com>, 
 Thomas Turner <tturner@lineageos.org>, linux-clk@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, 
 "Claude Opus 5.5" <noreply@anthropic.com>, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261206-e850_acpm_clks_unstale-v1-1-3eda94959b0b@linaro.org>
References: <20261206-e850_acpm_clks_unstale-v1-0-3eda94959b0b@linaro.org>
 <20261206-e850_acpm_clks_unstale-v1-1-3eda94959b0b@linaro.org>
Date: Wed, 09 Dec 2026 16:25:55 +0100
Message-Id: <179682995558.3916230.5696101536391650779.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1975; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=T9QpKt3egaz3Mov/hyIMbkIldWyi95go0AvbM4hCIJc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmSxayh89f0GC3w9uz8kGxjVJfyakfEJWFh75OeJ70PZ
 6w6XcPVUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIk8OcrI8CD/XUW8YMnal0eD
 D81ScfQ9cDa+PfR17Kssl/iHN8y2vmf4zSZZYiSrs3PbytaaSzfTn/1a72L3aPOPoo1mDScPrAn
 K5AYA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> Some clocks sit at the bottom of a chain of PLLs, muxes and dividers that
> can be reprogrammed without the clock framework knowing about it. On
> Exynos850, for example, the ACPM firmware reprograms the CPU cluster PLLs
> on DVFS requests, and potentially on thermal frequency scaling events.
> ACPM controls different clocks; DVFS clocks is the main usage at this
> point.

Yes, but working behind the framework's back and expecting it to keep
up just can't work. The framework computes and caches rates from a
topology it assumes it owns. The flags that bend that rule are
workarounds, not a model to extend.

We are receiving more and more (AI assisted) core changes and, TBH, we
are not very keen on taking them. This adds complexity to something
already complex, to work around something the driver should not really
have done.

For now, I'd rather clean up the framework and remove flags like
CLK_RECALC_NEW_RATES. It is another Samsung specific flag, born from the
same problem: the cpuclk notifiers rewrite the dividers behind the
framework's back, so the core has to recompute the new rates after them.

On Exynos850, which side actually owns CPU DVFS: ACPM or the cpuclk
notifiers in CMU_CPUCL0? Both reprogram the same PLL. If it is ACPM, the
notifier path should probably go for 850 rather than live alongside it.
For the stale rate itself, I'd rather see the ACPM clocks as opaque
firmware endpoints, without the CMU parent, or the firmware reporting the
rate, than a new core flag.

Samsung could definitely help there by moving the DVFS code out of the
clock notifiers into a proper cpufreq driver. That can be done with an
auxiliary driver, to keep the DT ABI stable. This concerns the
Exynos850 cpuclk code too. That would help us tackle the framework
problems, and eventually maybe give us some wiggle room to consider
driver-specific workarounds. Right now, it would be more debt that
gets in the way.

-- 
Jerome

