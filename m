Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798341959;
	b=EsNhcXAF2uwbKI7xom0uHmegFBkh2g5Cg2lV0/sl3ehReDHYGBphPtb8gG/sujASycGn
	 oUoWvVhsRHIkxW4IDMrhiEUzZQor0LLOkjywwfC+eVWUG84a1EGqaQHL2Q5/FAd4UJPJI
	 p+Wd7kAJBiDbrJgcMZLp7DUnuPtYqBNcGhI0rKQWBnCTIewIXmuFi6ahdfvV1QYnoP2Dq
	 sQbroKr6N2PoI+7/CLY8B0RVSBBDRfqEoSqk5Qhfj/wuyimi1g8g1KPSBoy36sBB06TK5
	 y5/rEQ6nTav+sANaoXDlShYqwDzd6dKTjZjBwKUaAVzAHXkFjtYBOi2YWK1Gz3zGJNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798341959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=bDXGKpKhaKiPit83rVQhH9n/2Q+cc1Z+/BzNht3ds5o=;
	b=EkmzUGjoRSHmFz5hcrEd7mlm06oFV58Uqpet5CBgGXxU60x652JVdQRxxar3j378YtTZ
	 SOY1hUChAuKAJUAiNwKWQDKE4SHaiYvarChhBTfg/mb+wqaeu7/tTZeAeidle3tVkZgSk
	 PKoBedIuu5lzTR83p9nnrv0/7gtLx5P+WHDqyzWhJfQCeO0SMipJpLKQd3wjDlRJDa4sr
	 rrG2CHixIPAKLkgRZ2E18aTPBfOWbkJBiZuBjgdbHWhp4aQ0cFWVeAMg64mf9iJ2RyRgB
	 AAtKRm8cfB/uf3hvW0mFShuBAPgScm7VF/ZzR1y3L0CUGrZHl7RNU97VW/skbVxtfGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m49S629l;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D60B606A320
	for <linux-samsung-soc@vger.kernel.org>; Sun, 27 Dec 2026 03:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D60B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m49S629l
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efce28383aso2663645f8f.1
        for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 19:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798341957; x=1798946757; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bDXGKpKhaKiPit83rVQhH9n/2Q+cc1Z+/BzNht3ds5o=;
        b=m49S629lVMVgloCxHNk/Ljnv+aE3fwja1GSOwe7VDNI98yvwtDxGHsY3dvumCvOGf4
         E6vif5MCWigQBWAbMwkMD0IwU/mPGNe39mP6VhEvg8oasPQvOkd98klT9YGxZQ/HWFnC
         Ailg/9Arj3dsM6cWl8XgQs0VYN3cCXOoz5dG8UTTXPLDoNLxqFXK1CeNXh3CtsrT498E
         GcKCwTR5XSitR9BOx43MecYg6WSkILteenusai4AzupVXJ5vB+IPPp9HFzS289+SRtdJ
         C3tUBm9R3BsZ4r5piFfAsM9Cr6SeH85b+z+WK8IsInXPEQlyfhsDEMDIrsjejwwXLyfJ
         xCyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798341957; x=1798946757;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bDXGKpKhaKiPit83rVQhH9n/2Q+cc1Z+/BzNht3ds5o=;
        b=XJx3Y6wazXtiQxBaC7IO3X2hU5tpTQ5cUto+QBVUFUybS36dzSn3cSY7XZLeUJmUga
         c+KMK4OD0J0n95C2ZML6sBe7Uf8hQr1DnqoIQBSDcuUBssEKFl6FNyfoOGfk2azbfjuH
         7cFTPTcai5CFCV2nDSp4Pydc29pynrbCpXMVwpIv+lbsj2gimxzkJF6HTguMKIVhj5Z5
         8hjStH53+OelqxB4l7yoO4KFBKAJJYk5vIoxXuPUOcrf2zXMXnznUtDdPDwbIcRKXcHQ
         o88bHENo7MRi9CmiL4rMm/dP+L84r+m4PpMqKZyeW28xDSTjSHSGTmiriRqG6mzxyjaQ
         pM4g==
X-Forwarded-Encrypted: i=1; AL+hErH5S6AnCGkq7TaUoOUKOvxZBPmVVHvG72G6vka18jF+fbq3lsUVdrNML3FZvgvYSqLoiHnktdM2+jEfDeO7u+yqBg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFlyMfqhGljyeA16k0ayVUeYecPv6t7VoH+pnmgK8VCjvrp8ea1
	50YuErA4gTBe87wpecAonn1ogg24Tup85vptu2BcqKm82jraPklg6hHyOOaHlCmkpyE=
X-Gm-Gg: AZFdTZe3OVsVEbqrmrxbYY4V1LNx5MA5yuas8wIFeCRRNRGmdcN/pRVW6pWtHs/GTWM
	0hibRLMPgY4gRrbh8p8ipSaMTA04WrSsoY+Z852k3U8JbUVnyGu0BOn3zJP3026lLERfWbuFlbu
	2ocJE7gCHN1D1pdN+vKgiuuC0zlKi5jSLMfrRmE3QXVxo9ndOPjVIXRf7WX+FwOsTc8QCwGXSjd
	ySlLPVa8ILCRR1B+Z6Jhwzgy7jO8Vo+1AALDyIpErIhW9yjfst786pFgWRsGwzknrLbEEkzngjI
	mO3Bmg/AqVcQ9lScsdIQLtLBFLcaUZN+mUOBJ2MkQmM57GJCub5/uCUUDwY3vzLZEcaUr8mRWHK
	DoRoqhBpzUa2Cw3dRvjKss0Ek5YIk/6owupJj/eMgLqELn8J87yGdJXE1BPGWKp18X4p8TIoZob
	eLczlbysB8BE/THnSCllKBabShbTjkvkbyC7rL/pMY6Kek962n430F7dzIrXFCf7gOGJZhi3nmk
	FcT2nmQrt8+tluKygLyQvAxHxx4RGGQzimyTAY+wXhTU/JgIyeLxkcnRWbVNm7yQnZE9lXc/8Ht
	pHevWCLEQDFBNb3vVU28Ft6KP8ERhfV7FZCBt4+wdinMaVstS+tLQ2Y1RwiU1x1Dv8vMI+g1/TP
	T3DsR9BmPTUeyyvfB+/T9161PAdviDDsnmu+b2ClXxaq15nUvJcZrnqRSCD0sx7ALK2ZsaesniJ
	Kf5rskPuXkxAF13TUAeGDC6EzEMKncqa25uBSvjU55VEUrcFkZs3NF1nzyqYNGNii+RRIzTfSY9
	jSW8JoUEwLqKeVb0Mlt6VJM91z29IgrQO94qiUp1zEK6g==
X-Received: by 2002:a5d:5d87:0:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4f00dc04243mr27766737f8f.37.1798341956209;
        Sat, 26 Dec 2026 19:25:56 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm43983257f8f.37.2026.12.26.19.25.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 19:25:55 -0800 (PST)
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
Date: Sun, 27 Dec 2026 03:25:53 +0000
Message-Id: <DNV70OBKD5MR.3RJ0WZEGCM98Y@linaro.org>
Subject: Re: [PATCH v3] clk: samsung: exynos850: keep APM RTC PCLK always on
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>, "Sam
 Protsenko" <joe.skb7@gmail.com>, "Krzysztof Kozlowski" <krzk@kernel.org>,
 "Sylwester Nawrocki" <s.nawrocki@samsung.com>, "Chanwoo Choi"
 <cw00.choi@samsung.com>, "Peter Griffin" <peter.griffin@linaro.org>, "Alim
 Akhtar" <alim.akhtar@samsung.com>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>
Cc: <linux-arm-kernel@lists.infradead.org>,
 <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261224-clk-exynos850-rtc-pclk-v3-1-3100b968f26c@gmail.com>
In-Reply-To: <20261224-clk-exynos850-rtc-pclk-v3-1-3100b968f26c@gmail.com>

On Thu Dec 24, 2026 at 1:17 PM GMT, Adil H=C3=BCsrev Tepe wrote:
> gout_rtc_pclk has a consumer the kernel cannot see: the APM (ACPM)
> firmware. In the handler it runs for a coprocessor MIF/power request --
> i.e. whenever WLBT, GNSS, CP or CHUB powers up -- the APM reads the RTC
> tick counter (RTC CURTICCNT) over APB before it issues the PMU grant.
> (The APM emits no log over any channel, so this was found by tracing the
> firmware image statically, not from a device-side report.)
>
> The s3c-rtc driver gates gout_rtc_pclk after probe. With the gate off
> that APB read never completes, the APM microcontroller stalls with no
> fault reported, and the SoC warm-resets roughly one second after any
> coprocessor power-up -- deterministically.
>
> Mark the clock CLK_IS_CRITICAL, as is already done for the APM I3C PCLK
> and the APM PMU ALIVE PCLK; holding the gate on removes the reset.
>
> Fixes: 579839a918d7 ("clk: samsung: exynos850: Implement CMU_APM domain")
> Signed-off-by: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>

Thank for getting to the real cause of these issues. I was seeing this
problem when I started to play with Abox (audio driver) and without
this change after ABOX initialisation the ACPM dies with timeouts.

If this patch will be merged like this then:
Reviewed-and-tested-by: Alexey Klimov <alexey.klimov@linaro.org>

I see that there is a discussion that it should be claimed by APM/ACPM
device.

Best regards,
Alexey
