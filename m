Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046486;
	b=aJbdX4zA4rD0IGOWq4FgRshuBx8WJFDMHHYlGQ3ExhPIN5PPfnVz5nP0mWRJFojGVCGr
	 cnnQXyc+XYNC+/EbeOCTvFpAj3/Uf/lsuUOqvqIi6/7IlnLwV868pTEsatPx0yX+RC3qO
	 IJ9bvbyW7BK7YSRjWo0bxsRWl7mx3N0Ki+7PGhGccL//GzTbRRuvIxBoQBSmEX3m9j2qp
	 Y/rdRx3xwGD5kaBperVN0VK0vo2E5rLPp2Ti9JabtKa0rP3TCP1HslYdiQCGi7nwLmJ1k
	 xSd5OBiBw9PlbnxuygU2q1rjYS4LbXJco/lHOzGadl3q1g7WzBTvm/m3WjIBc+j4XKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
	b=hs1/4i9uDy5CjWR6lUrHzuMnN+XM/MQUupvWp65Zx2Mb7tEbNsM74mCtFkIANBD3csD0
	 KCLdy+47oQgkqEhHPMqa9m4pFe0ibU3RdOWUfqB7BGUE3nmSdmoX6UkUesIO7xX86gziI
	 MZXvPYWNA7J906/r3Kpo9ycritAY5XFNYtZK84wpIThi8S2HjPm1Flw3zpiom2uXQE0jS
	 07p5AC0hyZXtrkDrqKFffTc2wPjO2r7TfdrL7v4fM15P7t/Lga+06Km6NkGaSDxWsPQY2
	 i92TlmMuaQ60SlHDxoO/R6qw7zHXEE3eXrYotDv1hDRTmopxjGhOQhSqftDYrtGRM0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKiwX5n8;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAA3606A31A
	for <linux-samsung-soc@vger.kernel.org>; Sat, 12 Dec 2026 03:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFAA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKiwX5n8
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so1105794a91.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 19:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046485; x=1797651285; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
        b=KKiwX5n8+93yYwY6r2sDqNEm2J2+PX20Ui3yg1nnijykY7qsXEE6nTLTYVNZzqnYNK
         IMxlZ72D3GP9WByVw0GwyFJmvxrhXvsgtLPkNLxjNe9Dg5UxQkvzVnglEQ9Wr17eI1Bv
         WHzZPrBZ7IXouMg0A6PIHnrmWkaFQFSot/uWY8OPQ2lI4rKQ8CwaBxt7nvyV72wWquj2
         mdGrg/0cR5TtK8O33mh9A1hYScaQPFAUjsleGYYnc5kUTuzVEq9AL0c06JjPvqiynIxl
         ZYAgZVdYkp9VkUeZ+DJi84mlLERzQPB9hxTRI2HwBKv+sqTx+T9MtznpUbHq5d/7ky94
         dYHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046485; x=1797651285;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
        b=u0Sc/WpMLno9PDH8BYLRJkYng4eo1zL8IzVGVqTrSNtohRKkNQYk9SqN1jvxcO6IBC
         Nty1vHsNSseMYNNKltJALbjwtDG3bzL/S/oL7kmHsHhDpQMKZcJLpL5xIVHHCOeIDhiv
         WI+HlOX2ph+99KiHQU/Wt6WSq7V+7ExToanBPHVUS3V5ZHQb3pu/8P4v/w0CWlZv07P9
         KMDbM87KNabyqPQ23p82Jog/Fdoovcc3KDg8WvwjXTJWXtZIXVjwOoxPEUYeG0rTUj8I
         ZeRhEEmUp/bgzAeZCU0hUDtlgKEK4MUiBgxpnarTufUMSIP1x+Bbhl6oHS9/hMmSTlST
         6Xnw==
X-Forwarded-Encrypted: i=1; AL+hErEr4wsLT/8uDfphJsfJ42pPW2vs+WlVQBq2k1ycUqtt5uPy7VKvBEE/l2dDDHr8waYlegvpsAYaT5odvfk6aWY8OA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+wW6hvwh9xs4/NyvuSuFEpsagKHmfN50Q21toG1+RD0NLzDaQ
	nJTPT4kXeF7qH1xw1TGAEhCReWVSiTPOAgP4PYH+sKMfEnpAO1ctHaNG
X-Gm-Gg: AZFdTZdmz2InjVdn9NPO6OFdvHMBmd3lhRpOCsMsz3+we6KNqbcLhjV8cBWuP1t9ijC
	UHkgykm6WTDiiPAAiGkTzz+tUfp5K+oPhlkAMYzYmF1dIPPZCirEqHhWz50Z5nuJQbET66W2Qix
	t6pIck3Tnio91OoPWUDjHLT9ly/xvsDr491/lD0voRhifsqPmAO5nY8JyuzobFI9HCMFJDzi/Fb
	PfuRU+IWJYB10i8Cpz1aZ5i9fhqZ7zqk/0g6nMo+/Y3CRiJ0hvQ77AgEdOFNL7TZBty9bF74Ho2
	SGHt8YWyp1oyxUJXiY//+SrMJF2kvOsTrLFg+x2Ze02dNZg203MsMApVjB44UzZy6Vf1jAnU+HQ
	T+CorWbv/zoyPcnHjYJIvHfVHPnKCItFlE7psl0yJKF3fVgjg/3EHV4orV+2w4dCK7nkO8Bnk07
	D+4tEe0U2Mrvm4a1MN+TTZTiBi2TiVuLX7b3xK32NsgdeyWmqQIPqibDSzqIgjuU17yG6kSfc1C
	dTIdX6fDQ1waje86c872BL/712krFYE61xEl0jhTy/Pib6JK7I8Y/duz1RUtNqQWXQIOHhkscUv
	Hxd7uRHEd7YyuY94DiqzJMXjHz/3rw==
X-Received: by 2002:a17:90b:4c0f:b0:3b3:fd13:683a with SMTP id 98e67ed59e1d1-3b8ba80c839mr4116198a91.59.1797046484991;
        Fri, 11 Dec 2026 19:34:44 -0800 (PST)
Received: from [127.0.1.1] ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05aa35sm6146910a91.8.2026.12.11.19.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:34:44 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Henrik Grimler <henrik@grimler.se>
Cc: Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Chanwoo Choi <cw00.choi@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-samsung-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] clk: samsung: exynos5420: add VPLL rates for 650, 700
 and 750 MHz
In-Reply-To: <58e3580d-4488-4d13-80c6-27189e26991c@kernel.org>
References: <20261106054210.2893230-3-nirvanah@nirvanahyj.com>
 <gab995302678.0.1795335886363@nirvanahyj.com>
 <20261201094226.GA817@localhost>
 <20261205134340.2439865-1-nirvanah@nirvanahyj.com>
 <58e3580d-4488-4d13-80c6-27189e26991c@kernel.org>
Date: Sat, 12 Dec 2026 12:34:40 +0900
Message-ID: <179704648064.4008421.14136944693000746145@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On 05/12/2026 15:10, Krzysztof Kozlowski wrote:
> I have no clue and I also assume there were different bins, I think,
> which could explain missing some frequencies. This should be compared
> also with vendor kernel for Odroid XU3 and XU4. And with older designs
> as well, because this is Exynos5420 as well and vendor kernel clearly
> limits MPLL at 600 MHz (e.g. arch/arm/mach-exynos/clock-exynos5420.c
> from Galaxy SM T800 vendor dump)

Thanks, I compared them. None of the vendor kernels I checked has a
VPLL rate above 600 MHz:

  - ARTIK linux-artik 3.10:          VPLL max 600, GPU max 543
  - Hardkernel odroidxu3-3.10.y:     VPLL max 600, GPU max 600
  - Hardkernel odroidxu4-4.14.y,
    odroid-5.4.y, odroidxu4-6.1.y:   VPLL max 600, GPU max 600
  - SM-T800 3.4 (clock-exynos5420.c): VPLL max 600, GPU max 533

In the SM-T800 file the 600 MHz limit is on the VPLL table (the MPLL
table has only 532 MHz), and the G3D clock comes from VPLL. The
G3D ASV voltage tables there also stop at 533/543 MHz.

So there is no vendor or documentation basis for 650/700/750 MHz on
VPLL, only measurements from my board. I am withdrawing patch 2/4 and
will not send a v2. Thanks to you and Henrik for the review.

Best regards,
YJ
