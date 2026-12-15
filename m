Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330958;
	b=tbd2rDbU9CJxaXmO0BXj6Ookm77GAyVKzZrMras3nlBkJmORAwVUhdVIX2wPopYW9GXh
	 sdg6y6KVEs2djggCqTzBZqy+FNH+Z5IRPVYxbhBecx7pZ8bTND8hmbD/j6puDzn/9p8Or
	 nP1bMN07nV9tn/GXsbaWpimxpownzXkkUF49iZTzdGL6BcSahG2Jw09vuRdkUhr4DQnES
	 y+KyB4a7UuGK+fVgIzr+/JdsjzXSG4oZXNP2V+u3/zfMhvX4xAY6wUStLyG/32pMJFr3G
	 6aosS6OweLC1EeDFz50NnxxmdzTrzvQdmtsnt9VrFMQY959/wNB5TT6RhDGi2rkXLyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=3Xh6JKqechtoGpTI2+hLoT5lakvq75e737BWug0XVdQ=;
	b=a94V6vr2MLe2dgfzE4b2toqBbVJP2wAbHdCp/ENorepB666TTe7NZoRHZP7M0is6oRnv
	 FOmnEbe7Q047tMw4zgBsbG5erPg2aSR42+jxw+wj1Gqsz+BGzEOUVRHkvUGMPiXd8qwP7
	 g6117RCwSVnALsy/AGwECAIpwCpdKIiYiZwFb2vSmhFkt2IwwCzgHkgXMpmwC/O+fUMlB
	 yKxg5PUXwMVPk3LlRW7Y4Jl4eBBqTj9VY0xj5Zs/ol/9Jqwin8wdQ7QVaAirlb8d5tO8w
	 YimZyAy8PNMPEgJvM7Y/wFFmtJ9g8mzdd/aA3L6w6jTiFwfol8DBoJkoRE0Ikm+iY/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oM2gXCrX;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927C4606A31D
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 10:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oM2gXCrX
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso293877f8f.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 02:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797330956; x=1797935756; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3Xh6JKqechtoGpTI2+hLoT5lakvq75e737BWug0XVdQ=;
        b=oM2gXCrXY4RZBTO+0Tfam9+lVyPz2a1MHBX9HnUftjT7g05JQUDxBKFUnl6+sEHlZV
         JL4FjHOHoc7A6cBD8PcSKJg2thKQbKLpiLxsevbGiklnIMqay8joxCiwh5GC1nSjnz5X
         /ZJVkGlpittJuJnAUrsLUZohZFqfMLiz7CGAf97O2U845i3y428x6yslSGHWXX1admxv
         f4mzquRq8biLAO3trOCJkZq2uRBMXwRNr1ohPCAab3TKW8Zqtq262vXrZ8gbnyd1mcEZ
         W19l/8H2szkgMQHTh0IHROuDDA5ydkMrYYBLZvVrQWM1AbyiU4nq7/wZT5cJli6W/ehV
         /LJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330956; x=1797935756;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Xh6JKqechtoGpTI2+hLoT5lakvq75e737BWug0XVdQ=;
        b=SST1YzJQiVjzCs9Y1TABN7bm17SsPh1dO06WCWmLzYOtWR45tdMu0bx89Qy9ZXlaL+
         +KSaOrjpi+NqcF9KWbzr4BiKYNFKPLkjOAMNWCArTqHfob3xNu6tqkxkuleWvfwJHLxm
         fa0oBbmeaFf8TDZ/xXZ2+XBb6KZ3tBJYnvF+Du6scwqnw0vs44mUm4fqyFYdpR6u2jwp
         gfEo29oWXh5Zj8pZyS4zSuZbsE7q9fqe4rxBrk7vlJngQFmLBwYFR1z71eT15iOrwC/K
         fv0xzpVpm0xQJn60xsMyY2OkUtzky0sV8KGO5jD37tv0strxbbaUmUH1jvNWJsut3vTJ
         Ga4w==
X-Forwarded-Encrypted: i=1; AL+hErFkCq8/CiFvcdkOjos4ZDZo2qpL0cYPPDg81V5st0IEpZKPbxlJFLIcPpbKgI1WvjPeSvI8n+Xej7opGLej5YBG6Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEGCQoj+cu+4qQ5UjnUyx1uExlJ7DRrq0d/IgihBhqbQ7W994KL
	dk7EicOPqH8F33ZFne9+mwOOpLDwU6cMkcUrbG1ClNUxMU6r3a8rjlUj4OMJ1bTHTXc=
X-Gm-Gg: AZFdTZfZ4E1E2B1m0izkjHoon94/INTuAAbh29sQf8JvZdNJR5YHCYlmnDTxX+32iHR
	f1mEWaw/F9KwwHBvvDTvu9DyBDWF7IFYQ5hz+fU8QcW6rHjlXofsWUeGM3MEYZuflJQXvmDARK8
	uj2sfcRedvzRd0CJzX0y6k66ZirRJARQ5EAzc6OB1x6CDZhzWEQJaBRGtdNbjyMeNHJewFOrlck
	KB9UG0nCkiuhPM4ZW4n6XQ36gS0ObHvaFSI7C+IZpP+a/YA6q785nCYV6ZVylw8aZwlV4uvxKPn
	fDykotMKySZh+tZgKUEx23DazMPcm/A0Gb+u/7xH0xkXsdXUgYGI7bSLRqZTKF2PviRiZX9HZPP
	+906e1WQo/+WwAFEgtymMAVjp+xjvdJtpuhNj4ydv29PXebt6/piKY5k54G0J2qcEb9a3MiHx49
	ZzdZFSo0nUaJqWUodLbdjZJBZF7NrAkYRydZ3tME/yx1XLs1k0TFYfzs5+2r3WF6teg9YTLVfh7
	BGuifxtOh94VY+k/aWdoNPG2XJljh1WxVhQlrRJfm3xwPmePfmgRuCLPTLhRDnmNkoH9cxvjSxa
	srGFiuhUpyQ5PdRPn56N3BGWtDvXT07nJRFcGEHPaYZtoJGzF/SLkinLR2P0xCFr2g+nO2+fj6W
	tn/tVrhQjPKHbM6TcifuSe7Y+3fcyuvdLXrc7BhMBgZNYYUMVxnyE5aN1Qj6vWLGpB3gLvpwd3z
	wIfdD1zL9L4UzlSc98hsW8ydmN9MXAGSlGKZiQXXXw
X-Received: by 2002:a5d:5f49:0:b0:4ac:7595:6f67 with SMTP id ffacd0b85a97d-4e9257de6e1mr3060201f8f.40.1797330955886;
        Tue, 15 Dec 2026 02:35:55 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f2957e8sm3537824f8f.55.2026.12.15.02.35.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:35:55 -0800 (PST)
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
Date: Tue, 15 Dec 2026 10:35:54 +0000
Message-Id: <DNL8NDTLARJN.2DZ1YYGP5MCD6@linaro.org>
Cc: <linux-arm-kernel@lists.infradead.org>,
 <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Sam Protsenko" <joe.skb7@gmail.com>,
 "Krzysztof Kozlowski" <krzk@kernel.org>, "Sylwester Nawrocki"
 <s.nawrocki@samsung.com>, "Chanwoo Choi" <cw00.choi@samsung.com>, "Peter
 Griffin" <peter.griffin@linaro.org>, "Alim Akhtar"
 <alim.akhtar@samsung.com>, "Stephen Boyd" <sboyd@kernel.org>, "Brian
 Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>
Subject: Re: [PATCH] clk: samsung: exynos850: keep APM RTC PCLK always on
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: aerc 0.21.0
References: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com>
In-Reply-To: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com>

(update Sam's email, put new one in c/c)

Hi Adil,

On Mon Dec 14, 2026 at 7:53 AM GMT, Adil H=C3=BCsrev Tepe wrote:
> The APM (ACPM) firmware on Exynos850 reads the RTC tick counter (RTC
> CURTICCNT) over APB in its handler for coprocessor MIF requests, i.e.
> whenever WLBT, GNSS, CP or CHUB power up. The s3c-rtc driver gates
> gout_rtc_pclk after probe, and with the gate off that APB read never
> completes: the Cortex-M in the APM stalls without a fault and the SoC is

Well, I don't see any data that confirms that APM is Cortex-M based.
It looks like Cortex-M though.

> warm-reset about one second later by the APM watchdog. The firmware is a
> consumer the kernel cannot see.
>
> Mark the clock CLK_IS_CRITICAL, as is already done for the APM I3C PCLK
> and the APM PMU ALIVE PCLK.
>
> Signed-off-by: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>
> ---
>  drivers/clk/samsung/clk-exynos850.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/clk/samsung/clk-exynos850.c b/drivers/clk/samsung/cl=
k-exynos850.c
> index ebcdde93bd4..51784eb0e84 100644
> --- a/drivers/clk/samsung/clk-exynos850.c
> +++ b/drivers/clk/samsung/clk-exynos850.c
> @@ -681,8 +681,16 @@ static const struct samsung_gate_clock apm_gate_clks=
[] __initconst =3D {
>  	GATE(CLK_GOUT_CLKCMU_CHUB_BUS, "gout_clkcmu_chub_bus",
>  	     "mout_clkcmu_chub_bus",
>  	     CLK_CON_GAT_GATE_CLKCMU_CHUB_BUS, 21, 0, 0),
> +	/*
> +	 * The ACPM firmware reads the RTC tick counter (CURTICCNT) over APB in
> +	 * its handler for coprocessor (WLBT/GNSS/CP/CHUB) MIF requests. rtc-s3=
c
> +	 * gates gout_rtc_pclk after probe; with it off that APB read never
> +	 * completes and the Cortex-M in the APM stalls, resetting the SoC abou=
t
> +	 * one second after any coprocessor power-up. Keep the gate on; the
> +	 * firmware is a consumer the kernel cannot see.
> +	 */

How to reproduce this?
Or did you manage to pull ACPM logs somehow?

>  	GATE(CLK_GOUT_RTC_PCLK, "gout_rtc_pclk", "dout_apm_bus",
> -	     CLK_CON_GAT_GOUT_APM_APBIF_RTC_PCLK, 21, 0, 0),
> +	     CLK_CON_GAT_GOUT_APM_APBIF_RTC_PCLK, 21, CLK_IS_CRITICAL, 0),
>  	GATE(CLK_GOUT_TOP_RTC_PCLK, "gout_top_rtc_pclk", "dout_apm_bus",
>  	     CLK_CON_GAT_GOUT_APM_APBIF_TOP_RTC_PCLK, 21, 0, 0),
>  	/* TODO: Should be dealt with or enabled in PMIC ACPM driver */
>

Best regards,
Alexey

