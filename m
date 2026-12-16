Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438073;
	b=3wK5By2OfbOhEWPrDBozMplpVROsGougHFHOBwy23RME5+mBtvCP7RZTlcYmZ8eCSH97
	 Jkes7kqUQcwpDV2YTA4iYwaHnDQVasUdNT7oiYKF4IXellg3AkcLgw73XQJbtxrED/acn
	 NfU4zAVK+oxr3hUpURQePF13GXRZdslxLKZISQxjoMO+NUgrYVhXdXUIb0QG5Hro3TfMq
	 VMTfd2kU5BnU+DF37mF5QyL/BJSb07mmDr4Svyswds5A1yDXLYmGp91EK5Z7Dd3co6AQr
	 86XtWRkyNBeizG1vgjZTSXyYP+nZO5AxFHpbwoNxjMm5vkln8ADLYJFRmLdjyobcEsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IOZ6Kf90xZliisGiHiDl8102GDPQn/E+frMZE6VjxCk=;
	b=T1LcyGGvRhvDBOllPJOSJDuuSNbyFpgh0K0AzogprTFpzYryYK9OikQwbas/EN+dC5sr
	 nWWYsQAQUU8ADr3ChIoS816zAct7kAeV8utV5fX2TnffJdkYWlKcblBRquKlCWparG5Sl
	 B6aLdiUxeIq5NZwcULkLeMzNiRUZtYb/6Bv9kPETMwycVzzR0KSjVsKqQsNWSyTRawNJO
	 QVVR9E3RLxSmNwYUs7rUywAoi5y/mzOtud/XanhL2z8ugD30VXgvJJLDcKy3c+Rgf/UWC
	 VP9RPPerpSiFB8Ie2XcvxtUrue7RECcp6AIbzlHXBAFRelm/f6fMw01ZUxONH/rzmcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="ivB4Z3b/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1AC606A321
	for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 16:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E1AC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ivB4Z3b/
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso391326a12.0
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 08:21:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797438071; cv=none;
        d=google.com; s=arc-20260327;
        b=pDanNqLUj6tZ9cb4AsKUDCmEhl2pRgkoYMwR3zWTdAw0qxc+c40L+XJsqU0PF7T/pC
         M3io1/BLmHXZTH5UcSsoyu5iucpMJMIqbQLkj4qq5Agay04PdvCrh4rHzOIdAly15eMD
         7vMDADQgPbP0KlNWpYDvwmhKjdGQ84YXdJy4ifnptP+aEl6oJ9m0TyCeGXsl/m2xd+74
         T5cfgzu1gHEeNHe7zIjRJCcRaNgtBYfClgMfpRu2hvsfOZGvHG+pzz19HgxYSoXz0kI8
         zelPNAQn00hr7Enb6WN10mRnrOwmhsaxmR/iqVRN6ScRkmZXqY701WL8NRhyWx8ENOZV
         JuSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IOZ6Kf90xZliisGiHiDl8102GDPQn/E+frMZE6VjxCk=;
        fh=i1hIytTaVoblc8siuT4M2HI4feWLSdXxliSQ/JfxumI=;
        b=VRjdvXyQptfA4ZX1nSMNLlNSScYaY0cmYT+pYs51Uji1+/wX0/CjhpJ2SrWzhWR5vP
         DjHYsFwvnH2IL6IGfgW3I4d1I3kDe+S0Qa8nlmwCUlbXTk6t4VrT6scyIbbmtqJ8OMDo
         EQk2UfvlzUH2TadDh8Vch/B/mwTpmrRBsvibxpTS3mzYkZClNW+pDzUpac8NFKNZmepG
         LCul19Jk41yWE1Fq1/1jFAFFawFKw9WpO2A4OB0cwoz2WTugwi6a1iifI2MFaYp7ALw9
         oMXo8aELkpBIjaWfDjNJxnH5q6Ee+spmJMMoYdCp5wxN7FLADZyA/mtJeIiTxHszIt1Z
         kH6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797438071; x=1798042871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IOZ6Kf90xZliisGiHiDl8102GDPQn/E+frMZE6VjxCk=;
        b=ivB4Z3b/lgmJCuQ6GEiKC2Xtc2/KfyriwnI6zb7KkM9UsndoAGcdSh5sYD3aNTXaLq
         uOilyYZVW1jfUJeFb1AOS7Q0/rVxywrExw++7rJfV/FPTU1aB2LpVXOHwiFcJf1c3U9K
         SEZIOoe5pASlnXt18BBM5M+e9LJl+13WvJxVQinlugDcc/9Vx/nOa+ndnoN0FoL3KfAz
         BMBb6d4pMDs/erhUaOUYov1VnR6ORWLBIfipXq5TC1jBtgjGbEYtdm6xilXX9xJMUxzv
         sOUBvSrXBGpWcQoNZN1yRAx7F4+nhXAy8rveqR5U5h/j+mU5/n5cfmH0JHE4fdNHWu86
         qrIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438071; x=1798042871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IOZ6Kf90xZliisGiHiDl8102GDPQn/E+frMZE6VjxCk=;
        b=jL0n7yDSxlStmcqnKDulhfqzZ9pwJqXQVpAHwWforfG5DhyaNJPQXGqSh72VnIC5QN
         lASy1XZxA7NTMKSw2V2k8IAq2Ju1G8qKa8JOa6pN/2Ns2PE4B47hRheCHue4HCbpUwz3
         1zhrb+pBVQH2N9PDgAwX0DAL+5NfiYqW4jdrk4+nS/H+0pPpdkAJDehLlpRNWV5lQE7q
         jSR0IE+3L6/OypW8YNkJ/e8tf3ATQwkBZVlByd3dkPdFyr+/IAoLZ3qZFlMMXNbSrBVV
         LcKJEiZ/PrAqHqnyGmuzrnF+lJR738D+CbWxZgbvSYCNM5nmRJG5IRVLyCTqt8vfcYIV
         yElQ==
X-Forwarded-Encrypted: i=1; AL+hErEuCH49hn40imMhVjixN5y5/jM+jJBz+jHDdKj3Q2JV3LKCnBSnTQmJrB2NbAGeZvfKPOaQYR1Wv9wX8LLGfjsOFQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0RbjiiwgOzIjdStpb8k5ELxGwZFF0guIBQLeXmRC9ZHCFOpR2
	5jRMLRcErOhhegJtGCIYQjGURP9rdc2vOc446loNfuLcdKiXLP4T6J1JCmViuXncasjgCz3pgC2
	e/0n1HwQS8wsIyTJrsS6MP3HY55yUfyFT77eJaA0MQQ==
X-Gm-Gg: AZFdTZc48d5efqdkoONc4Mi9YKD8m/MCt/f6ID+1URJe0TxqrlfLClGq0lmdyAEiWLL
	apAHEXBjg5uT0WFPbpKU3BixZu3Mwj7NaUMsTQUdn81fKxqbWRDO6NBkM6fQkA5EcI5YoStNNjI
	rmSG9OTMj15S7r3DV+WYl4I97oHNeC+qxJoFJx5BZwzXBjXdQJ0Pv9RhzdkDRO0ESOIGybXDOXZ
	HA3xUaDdj2Uu+dag9/IqGVoC0oiX9PhBSKBf2xvqD3nL7tnlo1vLKu/kdheL9i0mR8bH9+d60Dw
	u4T2aua8IVCQagZ/koiHgu9mcxUz6o+lUGsd3Xn7CFjNUskh1dZgIuSsAusm3SXauTbKBUi4LkS
	5eH3WyGf9iIgcOLfMV6ktsBIlkOmYxPt8C2WUy84mrnr7g7SrjrRnPJz2pl32jgAGmY3F+3S7ri
	kMGxrN3gtnqyFcwXskQVUMiiXMBiii0RF1ZGadng==
X-Received: by 2002:a05:6402:438b:b0:6c8:2c89:5c1a with SMTP id
 4fb4d7f45d1cf-6ca905b89f9mr329126a12.5.1797438071274; Wed, 16 Dec 2026
 08:21:11 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org> <20261216-sec-acpm-fixes-v2-2-6f20d64def7a@linaro.org>
In-Reply-To: <20261216-sec-acpm-fixes-v2-2-6f20d64def7a@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Wed, 16 Dec 2026 16:20:58 +0000
X-Gm-Features: Aa3M54otGvCyfw6MJrINRuEwIXfkpyqPlV20bgp6XhSQ44vS4zva9Om88SXKtSs
Message-ID: <CADrjBPoKcYCFZBodi=cf-MM+6YeZOpDONJKXXKgc=0m2PCOUnA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 at 14:17, Andr=C3=A9 Draszik <andre.draszik@linaro.org>=
 wrote:
>
> All S2MPG10 and S2MPG11 regmaps in sec-acpm use REGCACHE_FLAT with
> .num_reg_defaults_raw. This causes two problems:
>
>   * REGCACHE_FLAT does not implement .drop, so when an ACPM write to a
>     non-volatile register fails, regmap cannot invalidate the cached
>     entry and subsequent reads return the failed write's value instead
>     of hardware state.
>   * The common and meter regmaps on both PMICs, as well as the S2MPG11
>     PMIC regmap, have unreadable register gaps left invalid in the cache
>     bitmap by regcache_hw_init(). When debugfs inspects those gaps,
>     regcache_flat_read() warns about a zero-initialized flat cache and
>     returns 0.
>
> Switch all seven s2mpg1x regmap configs to REGCACHE_FLAT_S so failed
> writes drop their cache entry and unpopulated entries return -ENOENT.
> Also drop .num_reg_defaults_raw so cacheable registers are populated
> from hardware on demand instead of triggering eager probe-time ACPM
> reads.
>
> Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
> Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/mfd/sec-acpm.c | 21 +++++++--------------
>  1 file changed, 7 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
> index b62372235a88..dbf0fa7bd2df 100644
> --- a/drivers/mfd/sec-acpm.c
> +++ b/drivers/mfd/sec-acpm.c
> @@ -89,8 +89,7 @@ static const struct regmap_config s2mpg10_regmap_config=
_common =3D {
>         .rd_table =3D &s2mpg10_common_rd_table,
>         .volatile_table =3D &s2mpg10_common_volatile_table,
>         .precious_table =3D &s2mpg10_common_precious_table,
> -       .num_reg_defaults_raw =3D S2MPG10_COMMON_SPD_DEBUG4 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg10_pmic_registers[] =3D {
> @@ -142,8 +141,7 @@ static const struct regmap_config s2mpg10_regmap_conf=
ig_pmic =3D {
>         .rd_table =3D &s2mpg10_pmic_rd_table,
>         .volatile_table =3D &s2mpg10_pmic_volatile_table,
>         .precious_table =3D &s2mpg10_pmic_precious_table,
> -       .num_reg_defaults_raw =3D S2MPG10_PMIC_LDO_SENSE4 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg10_rtc_registers[] =3D {
> @@ -172,8 +170,7 @@ static const struct regmap_config s2mpg10_regmap_conf=
ig_rtc =3D {
>         .max_register =3D S2MPG10_RTC_OSC_CTRL,
>         .rd_table =3D &s2mpg10_rtc_rd_table,
>         .volatile_table =3D &s2mpg10_rtc_volatile_table,
> -       .num_reg_defaults_raw =3D S2MPG10_RTC_OSC_CTRL + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg10_meter_registers[] =3D {
> @@ -217,8 +214,7 @@ static const struct regmap_config s2mpg10_regmap_conf=
ig_meter =3D {
>         .wr_table =3D &s2mpg10_meter_wr_table,
>         .rd_table =3D &s2mpg10_meter_rd_table,
>         .volatile_table =3D &s2mpg10_meter_volatile_table,
> -       .num_reg_defaults_raw =3D S2MPG10_METER_BUCK_METER_TRIM3 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg11_common_registers[] =3D {
> @@ -273,8 +269,7 @@ static const struct regmap_config s2mpg11_regmap_conf=
ig_common =3D {
>         .rd_table =3D &s2mpg11_common_rd_table,
>         .volatile_table =3D &s2mpg11_common_volatile_table,
>         .precious_table =3D &s2mpg11_common_precious_table,
> -       .num_reg_defaults_raw =3D S2MPG11_COMMON_SPD_DEBUG4 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg11_pmic_registers[] =3D {
> @@ -327,8 +322,7 @@ static const struct regmap_config s2mpg11_regmap_conf=
ig_pmic =3D {
>         .rd_table =3D &s2mpg11_pmic_rd_table,
>         .volatile_table =3D &s2mpg11_pmic_volatile_table,
>         .precious_table =3D &s2mpg11_pmic_precious_table,
> -       .num_reg_defaults_raw =3D S2MPG11_PMIC_LDO_SENSE2 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg11_meter_registers[] =3D {
> @@ -371,8 +365,7 @@ static const struct regmap_config s2mpg11_regmap_conf=
ig_meter =3D {
>         .wr_table =3D &s2mpg11_meter_wr_table,
>         .rd_table =3D &s2mpg11_meter_rd_table,
>         .volatile_table =3D &s2mpg11_meter_volatile_table,
> -       .num_reg_defaults_raw =3D S2MPG11_METER_LPF_DATA_NTC7_2 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  struct sec_pmic_acpm_shared_bus_context {
>
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
