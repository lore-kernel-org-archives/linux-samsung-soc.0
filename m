Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796403470;
	b=IkqHrq1CvadWLSktKbE+WZOeCYlPBzOow+KQ8szRq25730NtpYiOpRn8mqx+PMKndN3Q
	 sDn9TVKmw5/58XFt/CS5aC+7r8Ovg4C4o7tEBA6iSDdhblsB8j6qEdbgeOOw/N04qoK9s
	 nI9cKMMBYcsHpIWNmF5Bn3BO9534rGTJ/sGthE4nugKbPuVb/Z0bea8NbzciWgWs28twa
	 z71SXNv+uZ0AeOmeGVe/rv+zMCFPLipP75asfP/57JmFXb8JR04Y4SxW2Cm8PrXoHlJWh
	 s/jFUFj8kYrIhlnlD9lBe/BXZmLzLhd+dEQ3s09wxceYjSEhzoFFGyYm1CC16iVuB/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
	b=raJVbrNJEv2nWTSGk7jLoLB/BTZ2kjWj3tQQgqlQgZJRvBpOaKhlSJPmqO+hgT/MzVs7
	 /me4b2P5uEl7mAEwtcw9DO5dl5ZttG751x/wDoL/ZxjDBO7KHq8wSM6B8GYLlpx/LckRf
	 u8qjJtRKJ327sEivTCw+2oC1vdRd+Jtw0OzbJH/3906k03ETWkiCWefSRZj9/hgPPRT1X
	 pEB0oG5FPzuMpDA3basCFVCW41lOPVLZNkzQSfXcfV17q/xkWEoq0zL8Gbo9U5r8X4+nb
	 dw2x/vWSz3mqmKLknZ4keD5xSsq9tLKPzc2ycSAj1sTNwAw9GrpJQnxhwKhuxoVrVjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KIiBRZaQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878E2606A32F
	for <linux-samsung-soc@vger.kernel.org>; Fri,  4 Dec 2026 16:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878E2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KIiBRZaQ
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso1453818a12.3
        for <linux-samsung-soc@vger.kernel.org>; Fri, 04 Dec 2026 08:57:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796403468; cv=none;
        d=google.com; s=arc-20260327;
        b=L3xJG/GtlyeDgi79MSFJiQ+pDBoYi8vkTiD0/a/cHayotrhLFQtUQ1+t1JPKQKAwab
         uXjjuTKV0TsOWpG7powRicmza2rWNc4jcu4g49IphKb+0q1jRPbT9v0MlMzt+Sx+XQUY
         WgA8FIVk57h2ujRS+to5I3GZLXcDpm5KurX5rEIstpu0slMQJdAipeS4h6qyZuBnyDJm
         x52/95YQ5kAtUTOe56Zy91s3klMQxAG5B19zDnt8SPf39U0RPIBDFN2p24m17aXyyS9E
         w31cxo9MNWTaIdfyIeDBarh4IUXb/7z2SH0XuxzTLH7v2T0jVupmBnF9r21mboQWVI0w
         C1+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
        fh=40k1Ny+zxbav/k6e+5wkPq2idFXj6MWh3IRNLFG7Co8=;
        b=fBusdew3fWDb2zmXtMsdfo96WL4rJD76r8Yt9Lab62a+tmm7v2H8xk8jza8BTidZ/c
         6a5QR7Pxaww26thmcrCYP1bWgo5Iot8TpvPAbIt7up3U5u3LJqA6aOqdMxPmpaRWQ6Wb
         Uf6GaAFMYLBPFz7O2oKGA7U93r4u3ujukkQqO1tRF54t+SIDQOh7n5Gn+83HQ9KH6gbU
         +6VapQtI+qqCaB2AIYUQmI+It+3JXE9ExSoexFNp1twMA1Q5Og79ks5BrOVDVUUFbsuP
         dJn5f++0NWbiA9WOh/G3PT9nGr6omLgpPOdJMoJ28UBd/Dz69o12ySYzvGlkE+6RJOGK
         fojw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796403468; x=1797008268; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
        b=KIiBRZaQt4eZGePKlVp44boueWywb+mDropokSKLCzJuVCXw9/MT8xTnd4/b2NnbHh
         DD941k5kIDmELm09n2qkZqFk8Rvvxulp8m8tqh3AlI9jcmGWeI/dM0CNMrtjjjuESJKZ
         aHfCth7TH7pqgY9RLUkgms3bazk6WnnxkoP/neRHMvTpalwRM5KYmYEbJSTA+W3ir5eR
         1d9iatiQ2pfIyHa9i9Idmefv+YLCGedKW1JmGtJJ1nOJemD4wbtVJ89VyONSBiogSsjQ
         Q3NjX0DbpYtG3JrE91B0PgG9m56XhC3ei6UntGhqqVO3XwSJ01SWsuCUtrRUMX83+bIC
         6/fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403468; x=1797008268;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
        b=0CvId29e2e+GwuK0mMfj3038T4RGRTivHUZpAPIRkdMSYqnexaQu/sBz/tzGLupZqV
         ifGLh7GjreQWUwhh/S7JEVkayzctlIA/nMg/e+WR5gpDDeUqc/e8nr3GbZRhH9UasQUd
         aH7HfiN5ZLUmfGx6JnAVcRM2hDcJzOidURpFeuUDzXD4FzXuRtKQSVV73UkXNX8fkasC
         IPs0quwXVEiG4OosLEjbHjoKbse5Ibxrgr81XEVg8cf5Yz+zpbem7zi5ItvNaBE/Kdnh
         PsQwQuOEfkMqoOpvXfeGqpaNcWgTdezYslE/1VE/LC9+Q+x3d5uhkPGPLXSGjMJpw2B9
         MMsw==
X-Forwarded-Encrypted: i=1; AL+hErFlL3Avh1DMyq/STP6h2SasrVS0U+9f52jfczfgJTUmn5Fy0+oFlp4NjMB8xPXYZTqHjKeUxwkjv1Z95h6DlC02yQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+a0dASOmaa4iNvRPtHewqXZowPf9e2MgaVbZ7H2ieIuXEaLVc9
	gASbcFzyuvb5/mRv+hFwf6C3WQnMMPLbRA5uM85ldeC+J6i0LV5yVKEP4Coca05Yj6+bPKl79uw
	ASkCzJFoKvuH/bFLtqqAwFN5ApAcsq0U6+WBztHUXyQ==
X-Gm-Gg: AZFdTZdu/p+rNIfT0R50ZmfTLNlzEDMf8ZkhbhguCqyiQZi904Di420F7olf3WAoC4j
	Gokvy5W5rgOjMVosKhDkUVkr9kUGZp3em7HvZMUfb3CzTN5PyuUJg2NtPgwYDOG/19ikULkzFZ9
	0Ot4bMlXNNx6JqmOL6NZT7DAMUB4YZOVMxUca44iJoEvavcp1PuWN3qEFeJGJEt5xNzDXSOW7Aa
	5NBdrPCkFEt1mCWHAS51Ijm00+/q9rsJuzJcqXzRS3I7htFiyb+w5XqeEGd6y59XwnVu88fuqgj
	9Pk69u8ulZMwoEBXNg2XfrIUS31o6f7Pbfu4ZsLaes/nUyptqb2bS2oXob1JiZjNOk0kbAV3Cqk
	6G8+SMRQWtNX7y//ZqCB3HLm1qBTV/8+S/bDqPK3Kd0KbnbfTLvsEb/XczeRwwx5aMX/FFrE=
X-Received: by 2002:a05:6402:2812:b0:6b8:ac39:bb96 with SMTP id
 4fb4d7f45d1cf-6bcc1d0a4a0mr1582552a12.12.1796403467752; Fri, 04 Dec 2026
 08:57:47 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261203145325epcas5p4cbe000c2566285b42739adc780ed2812@epcas5p4.samsung.com>
 <20261203151046.1562399-1-raghav.s@samsung.com> <20261203151046.1562399-6-raghav.s@samsung.com>
In-Reply-To: <20261203151046.1562399-6-raghav.s@samsung.com>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Fri, 4 Dec 2026 16:57:35 +0000
X-Gm-Features: Aa3M54oJY03NLXWzx-bdqV2Q3ofAKMmSYu32UgxEFcQg7yMsIVVd1p4bWSH_Tw0
Message-ID: <CADrjBPp6TUzQ1UvqJsSqDb5ac7dvaNgHK=PUEDVodqeOeWhUJg@mail.gmail.com>
Subject: Re: [PATCH v4 05/14] clk: samsung: clk-pll: Add support for pll_4313
To: Raghav Sharma <raghav.s@samsung.com>
Cc: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
	alim.akhtar@samsung.com, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, robh@kernel.org, conor+dt@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com, 
	pokala.reddy@samsung.com
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 15:10, Raghav Sharma <raghav.s@samsung.com> wrote:
>
> From: Alim Akhtar <alim.akhtar@samsung.com>
>
> PLLs 4313 are found in the Exynos8855 SoC and it is similar
> to pll_531x except for PLL_CON8 offset, so re-using code for
> pll_4313.
>
> Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
> Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/clk/samsung/clk-pll.c | 11 ++++++++++-
>  drivers/clk/samsung/clk-pll.h |  1 +
>  2 files changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/clk/samsung/clk-pll.c b/drivers/clk/samsung/clk-pll.c
> index 3d837bd74355..7b0756127306 100644
> --- a/drivers/clk/samsung/clk-pll.c
> +++ b/drivers/clk/samsung/clk-pll.c
> @@ -1306,7 +1306,15 @@ static unsigned long samsung_pll531x_recalc_rate(struct clk_hw *hw,
>         u64 mdiv, fout = parent_rate;
>
>         pll_con0 = readl_relaxed(pll->con_reg);
> -       pll_con8 = readl_relaxed(pll->con_reg + 20);
> +       if (pll->type == pll_4313) {
> +               /* Offset for PLL_CON8 which hold FDIV different for PLL_4313
> +                * which is PLL_LOCKTIME_OFFSET - 0x4
> +                */
> +               pll_con8 = readl_relaxed(pll->lock_reg - 4);
> +       } else {
> +               pll_con8 = readl_relaxed(pll->con_reg + 20);
> +       }
> +
>         mdiv = (pll_con0 >> PLL531X_MDIV_SHIFT) & PLL531X_MDIV_MASK;
>         pdiv = (pll_con0 >> PLL531X_PDIV_SHIFT) & PLL531X_PDIV_MASK;
>         sdiv = (pll_con0 >> PLL531X_SDIV_SHIFT) & PLL531X_SDIV_MASK;
> @@ -1729,6 +1737,7 @@ static void __init _samsung_clk_register_pll(struct samsung_clk_provider *ctx,
>         case pll_309:
>         case pll_531x:
>         case pll_4311:
> +       case pll_4313:
>                 init.ops = &samsung_pll531x_clk_ops;
>                 break;
>         case pll_1031x:
> diff --git a/drivers/clk/samsung/clk-pll.h b/drivers/clk/samsung/clk-pll.h
> index 2457cf47c109..4825e1f5b9db 100644
> --- a/drivers/clk/samsung/clk-pll.h
> +++ b/drivers/clk/samsung/clk-pll.h
> @@ -49,6 +49,7 @@ enum samsung_pll_type {
>         pll_0718x,
>         pll_0732x,
>         pll_4311,
> +       pll_4313,
>         pll_1017x,
>         pll_1031x,
>         pll_a9fracm,
> --
> 2.34.1
>
