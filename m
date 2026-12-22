Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955798;
	b=HNnxbree9Tqdt4caBQGNkIg9HiLaLzarZ5POAymWrT4HB/9MQ6ouDmIeKA28H49Fke9C
	 AoZkIZZcY6A1+4OBNcBsNVm9TUNyZ/9Dv0taqYLzm0T2pgctLJYr8tE+aoJTsUxvfv6Uy
	 uYqMNt9VqnSnO3kfAXpEH2+aoLYAQ9c5J8tgFsvqHVYOtdvuStUh8y4Ie8vCgC1LA+B3Y
	 rfetBMnTmTZv7FLCRn9yIK+nox3KqMonBg+0YAehTPmyJLYmaNJLnyS0aGLDVII2PyJ4u
	 Gkksxyr5CyMcm1GDtQ6bUfxztnYnK1znawuzL14DQKcXwk96mT259ufMHgxZ7o3MUXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
	b=c5D/II/mzKLKgV1D/RHOG+TwVwD0VgaOXLCmewB1j2dNINpH5p+GtwyJyzny7NuArKNh
	 t6jmecJLb/X+mdC3YcbyUCQ//uAeni9nWR0kISaLPGqmBxNE/MxA5aVRHCouBJyvWD+yr
	 w/+STHNWywC9XUrN5vqbpDR4kh/a1qX7+4k6A8DNXw/XWOhlzbQbUyDdY+S+TwlTtcFe7
	 Ij80USPlNQIgwyy0a7x2cYWj5AWhTcEM7Jx79xfJup8v0Tz1agaPE2Sdwqt7uPSf4RVS+
	 B4GWTh5b0hfsBvzthzK/NL+IFxbRIYI/N5ZkRVTg7MGJn74Tj4M5ltzS6Ytss8kHYxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KTaEUV3S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A309E60A6F53
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 16:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A309E60A6F53
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KTaEUV3S
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71baaabbbb1so326502eaf.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 08:09:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955797; cv=none;
        d=google.com; s=arc-20260327;
        b=Tjwf9SOTVlUcLAgFyAlU3cDcpOE/AQ8ckez2G4jeH6I56WXUNLlPpQuQ7Pl5mqlLGk
         6OaJatn9VePoi3kUPjF6LmnVayWXiNUlNJktgpDsVZyEbv/1rDb/Qu/HX5kYb92T2J+C
         9gtceJId0/T6UxR1WTdHlJ9G6mfpo5F03kByUhBUPntoccuECHhBqbnVNEq0aCPSoiew
         XmcEq7/NhvIyQXkWDVzbiKuyaFFSxLUHNH9mCpfRuuqB7F3Sm4AqG0UTtEOqlM4OTy1o
         aqeSjqpE1AFwZIGARlihRvjBBRScZzzsSWLx90swTCSR1pWrEsuUvIB9XZwbUsAh0cuX
         WSVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
        fh=ZF0qMwzKuXLmadT1WoSO6Cit5VUaUc2DCcd31Rmt8s0=;
        b=KM1IsCaG6xZH0eJsLln6PCZV2sKQgfcMpkcmP2UsrVsWAUJxyA8FKtAkPWEDqYRu9e
         OiVlYYLZ7MA7JRp43pGNWkotom6GlRObjuYYVeUCnWmucR8RTUoI2E/uFkt6nLhCPtqI
         Tzk3DfB3Sst6udOPKVQ6L1J6+pH0s03z2Q4xEHp/G7jSvHgdtvHwFyRpZtZy6BxJM18x
         vkgrToL7TKX6707ALEGOzAun4/5LKOW+u23C2AZBNyhyeEB6p82wYJlOFCrTPoEBK7zZ
         /PtUUze9b/TP6POfxjprkYSftQHrONdk9AdgQK3+vIY+F1EuGoMrLDzTzHq5gfR5qeCT
         LN7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955797; x=1798560597; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
        b=KTaEUV3SfGUBPaGsvbjHA/F1tZwZSo+XSDCtLijaGv+40NKEYGEKj1l6gZ8X6cYahO
         xg9Rq/IAneg+ykSYp9yl/6W80o1ThHntrA8A/WvdFBmI5ngzV+A04mLPFKz2RLCirydU
         O3NSo675tbjo0vxrFRqbjYI10LNzFP24dmmRgacKgMGaSpLc3NpRGLXApSx94bOuXCJg
         PpTkfqHQ5henNkVZCrKhpdsftfHnrskNMrD3GVo68gx3NNPHDn+upYcL05TKXlbiC7ug
         /sdL2BNS37GixVdwBuV2z3kcoGVl7ZXgu0AvDjgxcy0MLnev97zByZVxSobl0UlBUTwF
         icHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955797; x=1798560597;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
        b=JhvIZCqN8QjSdZpdhsHaZQAqZ/bvicSDjzYvQgpMVdniOSEeLS1Oy/AIsTGTp7ceo6
         aMNhIqfyjP1QklbnnMjT0Rgu8wKP0bA0FOYrF/FPxY1RlRTCNRDu5Tmy+wDA9VI/v7il
         YRANBGk8FpbFtgAn8tOMddV93hMGXdXe6JQD59W8azS68lpliNX26MHzqqKvPU1VkMk6
         OxB/1Lt+kQJ28+er6qDr5VMn+w9cxCzxFH10t44AGsb6tWaS/zpDWb8AH3QnLzNgTDfj
         mgAnd1gcbYkOukJduJcpXgEW3x+unYcPV+6oynUXlCV+NiqLs+uo1TyCL0eXhLBNvsaN
         QZeQ==
X-Forwarded-Encrypted: i=1; AL+hErHjfQEOzfehdtmZLOhvCZzExcPGrhmswkoQGgNWW2GIhRAjZ5pXQMa/ETT21cSMll/Yo7lPznpKGeH0MamlMrU80g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFYCIJPCi2Y7EP4RS1Sm7EWt3Bz2sT8cwuf+UnDLAjJXZ+MIQNM
	FKYagxRzE9qAeXiimdFmAoZkOqfluaz31MBovV6OdNe38B7/y7X/9VvcvCe80GhY9Ry6UAHhs7+
	zHZ5cKjVGYkMnvUTcO9NBkwvXGHjbWkk=
X-Gm-Gg: AZFdTZfhNAb2MacGrgYirWX25Eo4wJtYuhHxyqGLMoW8BIL1cB30oDBPpLUozjCXbBN
	+79iFzpTRCKCBHqgPFVT2+c5pW5QMOa8i9M8AO9B2ksvEJu79ML7bDq4A2l/MBn9bgc3Uch6Tjj
	MJuKumH0BB/Z66E0Eu/2tz9RPnJ0rwe6eR9N8eq0zD8Ji6S+plK+/f6o47AvIZPl2qsXLYiBkbB
	nNxSpkAFoYAjg0JRy9VFbuIiRArgWublAkvWd1PDY1THQbJS++71fxILtfDTcn8OLEr4h9hYqU0
	pBRM1If2+QG0r8Zs1W9EVvqvyrEdYJLTvMW+mmj99vJSqyUyVU+Um5VgaxdolgMNxkQtpcYOgRV
	gmdw+4rKa6JgY4CQ79mREG7nsXtNIy1r2BR4Mg5FwBYzFZYd0LKomjZuE
X-Received: by 2002:a05:6820:c746:b0:71e:17e:50cc with SMTP id
 006d021491bc7-73ac6d3581amr1677164eaf.67.1797955796674; Tue, 22 Dec 2026
 08:09:56 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:56 -0800
In-Reply-To: <20261221-brilliant-cricket-of-mastery-6ee0dc@quoll>
References: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
 <20261221-clk-exynos7-peric-mct-aud-v3-3-b3c769a3b702@gmail.com> <20261221-brilliant-cricket-of-mastery-6ee0dc@quoll>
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
Date: Tue, 22 Dec 2026 08:09:56 -0800
X-Gm-Features: Aa3M54rxedAhtwNLBty6ItTza955OMhH8VezGc03ft6r4GZ78sEsbbUOOVpENgU
Message-ID: <CANiBRxePiDPhM73EN3XRJhQcDhQO-gEe63y5mrcnWqSKTpZrNA@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] dt-bindings: clock: exynos7: Add MCT, AUD UART and
 SRAM clock IDs
To: krzk@kernel.org
Cc: jbrunet+clk@baylibre.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
	bmasney+clk@redhat.com, robh@kernel.org, peter.griffin@linaro.org, 
	cw00.choi@samsung.com, conor+dt@kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	alim.akhtar@samsung.com
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> I do not understand last sentence. How could you even change any IDs?
> What is it about?

I was referring to appending IDs after the existing ones. That is
already required by the DT ABI. The sentence suggested a change to
existing IDs and I removed it. No existing ID is renumbered.

> Please rebase on https://patch.msgid.link/20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com

I applied the four patches from that series, in order, on top of
v7.4-rc7 and based v4 on the result. The header only adds the new
IDs. The counts use CLKS_NR_PERIS and CLKS_NR_AUD in the driver.
I should have replied here before posting v4. Conor has since Acked
v4 3/4, and I'm holding a local v5 draft (which also completes the
CMU_TOPC suspend save list and fixes the CLK_OF_DECLARE comment)
until review settles.

Best regards,
Jiang Tianyou
