Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626880;
	b=rWu+beiAIsbzpFThilcYZMis+2nGBAuybzKc/vq34qvsgyOJocGerpvPggTIClF2UE0m
	 /pJJg68rxR2bTTEGqyD+KAIGucqVXi4+PtfpPfcAiUKPi8zTdwxoaGu7VSqhV+W+4nr+C
	 mIyaH7XkH5jvZUbvjmB3Umnhselc4uAMrxu9U2ZD1qjGAFqKQOzM/iBNk/6bbsnhi1fr5
	 Iv3oAOyV0tYXHquNzDsVAVhMTvi6zOdfRoZi/yiT876369kWW1Od+FTgNGbvsf2Sxfdgf
	 fYquvhOldVcup5ihBb/P6N0MpOzk/UwEJHphxBauxi/PYXw8W20tPklKl4Kwgy5WR4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626880;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4m4/zDrN+3OfjjgixOAlqrG9fzOzjys9RX7KnS23Sb8=;
	b=5KoS2wuWkmKcCQhUJhjHHtn/T/4TR2KV6edeb6jsw/x4/7BfoHrgme7Si8Wv5QGfWrI3
	 uhgsUXdxnUy4gr+1D/WWKmiQzEkcyn3hWwaZmjh7VrYuCtniX+YKVpVyF3NU60NvXiGyu
	 wsLIdYIkvtIhtEG7NpR0dU9BDCExzPYwZLdXRbW9R79K8YIKWdZdGZuW89h5+34Hlom2L
	 qCNqOSWrQ+k3IpAW2j2hbN2Cdl+vPGuX3p9KAj6yPy+OPGwDvl3ezH9j/xu+XueB6T5jG
	 +/uk2XnRiCiYhdAbiy1QpMJokwrlr6JQEuOy+R4u6HB63KWHoJWOaZnB9qLfqyoBnVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=grimler.se;
	spf=pass smtp.mailfrom=grimler.se;
	dkim=pass header.d=grimler.se header.i=@grimler.se header.a=rsa-sha256 header.s=key1 header.b=ASnayqWL;
	arc=none smtp.remote-ip=95.215.58.203
Received: from mta1.migadu.com (out-203.mta1.migadu.com [95.215.58.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B059606A31F
	for <linux-samsung-soc@vger.kernel.org>; Mon,  7 Dec 2026 07:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B059606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=grimler.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=grimler.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=grimler.se header.i=@grimler.se header.a=rsa-sha256 header.s=key1 header.b=ASnayqWL
X-Envelope-To: linux-samsung-soc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6UftrOGE5qMkDabUZURl/8YvssUMKC1B1Tore5pQlxc=;
 c=simple/simple; d=grimler.se;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796626876; v=1; x=1797231676;
 b=ASnayqWLWhTjqOhFLGvAScna/zpLIO5c1GzelNOtY62UKPIP2bhJ6Nz/grn1ZCtd6TYuMWtc
 tmwTrffpslcJonVFn7xEw4yMimoYa9GGP/XW9rEzdOBJKukrOi3GHCH7NbuhxkuBHcs2cqfv7uL
 Q/gkWz+yAyVxLw5txg+Pp6Hw=
X-Envelope-To: linux-samsung-soc@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 0ce2c4235d41bcb1;
	Mon, 07 Dec 2026 07:01:15 +0000
X-Mizu-Trace-ID: 0ce2c4235d41bcb1
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 08:01:12 +0100
From: Henrik Grimler <henrik@grimler.se>
To: Lukas Timmermann <foss@timmermann.space>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] clk: samsung: exynos5250: Ignore trustzone clocks
Message-ID: <20261207070112.GA19324@localhost>
References: <20261128-exynos5250-clk-tzpc-fix-v1-1-fb0d9ba7b2fa@timmermann.space>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128-exynos5250-clk-tzpc-fix-v1-1-fb0d9ba7b2fa@timmermann.space>

Hi Lukas,

On Sat, Nov 28, 2026 at 04:00:14PM +0100, Lukas Timmermann wrote:
> Add flags to keep the trustzone related clocks enabled on exynos5250
> devices during suspend. This fixes a crash for manta boards when trying
> to suspend to ram.

Could you please add information about the crash to the commit
message? Did the error(s) happen occasionally on suspend, or every
time?

Have you investigated whether all 10 clocks are necessary to fix your
errors?

Best regards,
Henrik Grimler

> This fix is based on the exynos5433 clock driver.
> 
> Signed-off-by: Lukas Timmermann <foss@timmermann.space>
> ---
>  drivers/clk/samsung/clk-exynos5250.c | 30 ++++++++++++++++++++----------
>  1 file changed, 20 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/clk/samsung/clk-exynos5250.c b/drivers/clk/samsung/clk-exynos5250.c
> index 802300c945a9..3bf0876bbb2d 100644
> --- a/drivers/clk/samsung/clk-exynos5250.c
> +++ b/drivers/clk/samsung/clk-exynos5250.c
> @@ -614,16 +614,26 @@ static const struct samsung_gate_clock exynos5250_gate_clks[] __initconst = {
>  			GATE_IP_PERIS, 4, CLK_IGNORE_UNUSED, 0),
>  	GATE(CLK_CMU_MEM, "cmu_mem", "div_aclk66",
>  			GATE_IP_PERIS, 5, CLK_IGNORE_UNUSED, 0),
> -	GATE(CLK_TZPC0, "tzpc0", "div_aclk66", GATE_IP_PERIS, 6, 0, 0),
> -	GATE(CLK_TZPC1, "tzpc1", "div_aclk66", GATE_IP_PERIS, 7, 0, 0),
> -	GATE(CLK_TZPC2, "tzpc2", "div_aclk66", GATE_IP_PERIS, 8, 0, 0),
> -	GATE(CLK_TZPC3, "tzpc3", "div_aclk66", GATE_IP_PERIS, 9, 0, 0),
> -	GATE(CLK_TZPC4, "tzpc4", "div_aclk66", GATE_IP_PERIS, 10, 0, 0),
> -	GATE(CLK_TZPC5, "tzpc5", "div_aclk66", GATE_IP_PERIS, 11, 0, 0),
> -	GATE(CLK_TZPC6, "tzpc6", "div_aclk66", GATE_IP_PERIS, 12, 0, 0),
> -	GATE(CLK_TZPC7, "tzpc7", "div_aclk66", GATE_IP_PERIS, 13, 0, 0),
> -	GATE(CLK_TZPC8, "tzpc8", "div_aclk66", GATE_IP_PERIS, 14, 0, 0),
> -	GATE(CLK_TZPC9, "tzpc9", "div_aclk66", GATE_IP_PERIS, 15, 0, 0),
> +	GATE(CLK_TZPC0, "tzpc0", "div_aclk66", GATE_IP_PERIS, 6,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC1, "tzpc1", "div_aclk66", GATE_IP_PERIS, 7,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC2, "tzpc2", "div_aclk66", GATE_IP_PERIS, 8,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC3, "tzpc3", "div_aclk66", GATE_IP_PERIS, 9,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC4, "tzpc4", "div_aclk66", GATE_IP_PERIS, 10,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC5, "tzpc5", "div_aclk66", GATE_IP_PERIS, 11,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC6, "tzpc6", "div_aclk66", GATE_IP_PERIS, 12,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC7, "tzpc7", "div_aclk66", GATE_IP_PERIS, 13,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC8, "tzpc8", "div_aclk66", GATE_IP_PERIS, 14,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC9, "tzpc9", "div_aclk66", GATE_IP_PERIS, 15,
> +			CLK_IGNORE_UNUSED, 0),
>  	GATE(CLK_HDMI_CEC, "hdmi_cec", "div_aclk66", GATE_IP_PERIS, 16, 0, 0),
>  	GATE(CLK_MCT, "mct", "div_aclk66", GATE_IP_PERIS, 18, 0, 0),
>  	GATE(CLK_WDT, "wdt", "div_aclk66", GATE_IP_PERIS, 19, 0, 0),
> 
> ---
> base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
> change-id: 20261128-exynos5250-clk-tzpc-fix-b55da723eee7
> 
> Best regards,
> --  
> Lukas Timmermann <foss@timmermann.space>
> 
> 
