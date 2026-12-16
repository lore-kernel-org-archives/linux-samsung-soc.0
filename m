Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438004;
	b=w5We+sOkb1q2WBDqoHuRHUY2dTqzq78jIaweAUPh94U3M+lQoqeAPo75lDOUScepBk+e
	 I5b2//F1HYAw6DIg8DZLOS1GRx1FpXaBhBuCeiMDmlte8kEC7B+LnXhrwdwPqqDM1pcrn
	 OcyloRatEKo7OkgO6A3QENiADGNZ1xdMdcOqA4RZUbeMnsx0L3a7LnzCXVEkESERKYW1y
	 KzS9TfIHt9ssCeqaLUgbeevI+I/nnhBQHlDejnxvM0GLnczNy5YiE/7GX7OOvM5BgQUOb
	 XpphCzFXNYeiOhAC2ILDJ9u7skwIGbiRZhdT5B3wwFpZf94EpqAyvgs8qpSBBO34Ggg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pR7F6w8zA0+FGkVvWLmE3cCLzOeqnZ3PvJ7fl0h4Nxg=;
	b=B9f4E457X2IbDy/yw6XtA81hBCGAeYkpoVh1iCPqBq1OuaokOV/rWmhnTjWv1hJgdxTf
	 piZQcsKoWgi9QY/RreBcRNkK8LYEw67d4NtJYRlP9KpBqq2tOmAouycwAcOyD2pAJwvVO
	 nbuYP6Yw5RNhghq6hAzhuqzSNCGBsVEit6olFMrRmbz0ILa6ecYN9gC8k8S3BbQqmb7At
	 SG8kH+HcsNlGtyBm2miaSLai2p8K3c/oeUuOi2EgIgFYddv3ccNDrto3mBdUGmqCjZpy6
	 BoS27BAj8W5G7vBuzpvWukUEkERmvLPsZzPRpvshUPaHPslwWepmeEzI/nzZh47Q3AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pxgFG99c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9790F606A322
	for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 16:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9790F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pxgFG99c
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2553211a12.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 08:20:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797438002; cv=none;
        d=google.com; s=arc-20260327;
        b=p5Dh7iW42PYk+WT6nJCcepsz47liBNLgfBA1RqZf/iwgAwvvS27zLARxQKPk2zEwmv
         saPgJs6CWWBzwz+kM26p1a3y/IrXWemdqLRVlrUdBv8EE5Ds3/uIIVmigJnD02PpBgSm
         uf8rsycgiapTHfIQcO98OYUErPF5xjVFQrCw1VUjpIx5SV+y1KqJ0F4Wbm85DMhLA/KN
         dtE+XBGFR0d1o/B8e3Af/bWSxpYQmBcD7H5vEHBzJwD3WOyJJCC/0kSQEcBNCW7XFmbR
         8Lu1yT//nliDpYgQ86HU6T1ZQQy7ZO4QIOTKZmQRPdFl71Qom8Uc7NJww4BqaC918wVC
         cJQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pR7F6w8zA0+FGkVvWLmE3cCLzOeqnZ3PvJ7fl0h4Nxg=;
        fh=VVC39cmW3HaHFTfmrLouAnILus05yuxxhjnRGVeEGzQ=;
        b=BDXwOeUJYce8foJMsUHL3fpdAW0Q082hvm/BJ8N8J3plDgNE8L0CPYRkrV89l9QPbv
         rg+TjJevG0lc4fHXtGlMdWCD3wmSCppBl1vif/cpBGPixt0bU7ZxmN3ojX5zZpEx7i5v
         pEkvBOcitbBDxxTovescs3eawpBJ0qMyMDkeec9PEjtMSJV/h4yWzx4miZGspDhvyBJ1
         Yfdrs2i02QFvjkxvI8yPQeonMloIllG48pciw9icaQKiTN9UuXe0GdkdrgJyYGt0mwwl
         xMmkQrtbqXKb+wk7+7YnHA7XobnzrQuqIYC4fTTh/LAj2viPBDqhx9IVn1eawQzOYGj4
         HtMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797438002; x=1798042802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pR7F6w8zA0+FGkVvWLmE3cCLzOeqnZ3PvJ7fl0h4Nxg=;
        b=pxgFG99c4H2KKYoYCL1vOWXPZ4BOROdADWvqnKWbWIQ9Ipg7lRlLWT7X59uVPF3J/N
         NRSYhAp0NXNgazTD5BjxUtoYLrT/9iNaQmCAIjO45Dv8OIk1kCi/YHoaPwF+lqnjqY3i
         pxOgx7kVq0x8omT00+zb677186kEukAaaB1hBMb2DhTHM1gvLNtu++f3w/uW5+1sTWix
         Pm7xfvtJqczfOdXR7AiFpzov7Km0/f/Ioq7RxPSEk+/LkwQCX5/Lihf7ayNH4t/EW9o0
         hmr6Hmpdq9Q4v70XvKYQbBDf7UxIhfs9xlcZl9tIcIrqE1ZnnoVVBaRHwhXCskU1g3DM
         xs0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438002; x=1798042802;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pR7F6w8zA0+FGkVvWLmE3cCLzOeqnZ3PvJ7fl0h4Nxg=;
        b=J6GES6Ov06ppvTRoxbo/Xbd6eMROHbvjTirk4CQzWnZd7DhjxjQtfnn8hEFJxVS338
         0iwSEheHU5TSTGS3fh0M9i16FRGKoGLYtrimPLFOQi0lAJV7GrGXw49mxs0jxx5G3Rhf
         IMvbCt7Cg2PEbAxXOLoEOVuvrlzGgp8drPPUw5SrFfw+9bM/sZejNHo+aykXAL2vmIGY
         F8ym6il+T5V6W0wPK7hbA8zFNZ8StjdUkeORY+zlcd/tnmoFyG9fKuIXGBuBPUl9GKD7
         8v0yyk9ukHZnRnfBv0QT+M/fDftjYIHZlXIZ9i7cO7boPaXVX74shf8IfNnkn0uqwDDd
         Bbuw==
X-Forwarded-Encrypted: i=1; AL+hErEYA2ZWDmhIhbIda8/8u8xOEwi+v1+kyNT1f62EkbJ5T2jfUNMaHiMuoyKWd7/log+17wAQcIOAu5vOaiM8ljeVPw==@vger.kernel.org
X-Gm-Message-State: AB4q+uESe/zYWF4fackFt40l2I+6ZvZdX45kqXrwrdIRnqf6iqcDMqky
	LW651NNLlLytn1ZxUKdMWkv+NvpLvwiduoAI4SzjSmxXzcMD+gp4C/hsTPL2xNl/vbSxcbwq8fx
	FG7+nBplx/CBUJC9ZOpAxzYa4dr15JhTQ5KPYDHs/mw20jSj6CHE6+eE=
X-Gm-Gg: AZFdTZdCLLWgw+nnxI3Uytl6d+XQAJxTRuVTntAWv3WyxDE2x3xmXq/29jft2qw1A26
	yXXiWXIFnym9ScBdJJToyueDbcrvOKH1RIHBvb0Y+22l6BT4gtHJJ06Vw/bJ9mV6x0EKeMIIZID
	PkrbkzTLGOotRvZxJS6ZPvnBxjs7buY3i1ItmXXllGRnihBqofNBatu0+pfT9NsDuPvi4c50ZPP
	N3R643/95sYGrRCNcCxAWw1wNK9fSUG0mg3Mz0eNSg5CghXrRbObUeEHhR3gg1TZeJargPYtfQi
	T0Htv99GDzGgIcwgDHqBk0ZL69rzqjZ0YMYk4ENRyrY26EIBtm7zivE+31fT8uGeJMkQfVQdIRc
	zdYMaXv0l8pze1tXfq2UX4xB89wr/YzNATKBnkeTZs6rep4MeNWjH1EbgKArce5kWtQF5fxS6mZ
	ynfI9bzTllB8NoqH2J
X-Received: by 2002:a05:6402:60c:b0:6c8:4534:b242 with SMTP id
 4fb4d7f45d1cf-6c931ea9792mr1756258a12.13.1797438001803; Wed, 16 Dec 2026
 08:20:01 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org> <20261216-sec-acpm-fixes-v2-1-6f20d64def7a@linaro.org>
In-Reply-To: <20261216-sec-acpm-fixes-v2-1-6f20d64def7a@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Wed, 16 Dec 2026 16:19:50 +0000
X-Gm-Features: Aa3M54rXfmMcHNBrFrRk3Bwsj3Gpz3zvkeoDQMbwcC4LF29dYx9xrlIh22hLd_4
Message-ID: <CADrjBPpxdZRgqB4Z_sPUZnEjy9FZB_==y2ZcRL5wc+iWP-h8Cg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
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
> The meter regmaps of the S2MPG10 and S2MPG11 cache the METER_CTRL2
> register. METER_CTRL2 contains the ASYNC_RD and ONESHOT_RD bits though.
> Setting one of them makes the PMIC transfer measurement data into the
> readable data registers, and the PMIC clears the bit afterwards.
>
> With the register cached, regmap doesn't notice that the PMIC has
> cleared the bit: it skips the write when the bit is set a second time,
> and reads return the stale cached value. Measurement data can therefore
> be latched only once.
>
> Mark METER_CTRL2 as volatile.
>
> Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
> Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/mfd/sec-acpm.c | 18 ++++++++++++++----
>  1 file changed, 14 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
> index dfba9e08e09e..b62372235a88 100644
> --- a/drivers/mfd/sec-acpm.c
> +++ b/drivers/mfd/sec-acpm.c
> @@ -187,6 +187,11 @@ static const struct regmap_range s2mpg10_meter_ro_re=
gisters[] =3D {
>         regmap_reg_range(0x40, 0x8a), /* Meter data */
>  };
>
> +static const struct regmap_range s2mpg10_meter_volatile_registers[] =3D =
{
> +       regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits)=
 */
> +       regmap_reg_range(0x40, 0x8a), /* Meter data */
> +};
> +
>  static const struct regmap_access_table s2mpg10_meter_wr_table =3D {
>         .yes_ranges =3D s2mpg10_meter_registers,
>         .n_yes_ranges =3D ARRAY_SIZE(s2mpg10_meter_registers),
> @@ -200,8 +205,8 @@ static const struct regmap_access_table s2mpg10_meter=
_rd_table =3D {
>  };
>
>  static const struct regmap_access_table s2mpg10_meter_volatile_table =3D=
 {
> -       .yes_ranges =3D s2mpg10_meter_ro_registers,
> -       .n_yes_ranges =3D ARRAY_SIZE(s2mpg10_meter_ro_registers),
> +       .yes_ranges =3D s2mpg10_meter_volatile_registers,
> +       .n_yes_ranges =3D ARRAY_SIZE(s2mpg10_meter_volatile_registers),
>  };
>
>  static const struct regmap_config s2mpg10_regmap_config_meter =3D {
> @@ -336,6 +341,11 @@ static const struct regmap_range s2mpg11_meter_ro_re=
gisters[] =3D {
>         regmap_reg_range(0x40, 0x9c), /* Meter data */
>  };
>
> +static const struct regmap_range s2mpg11_meter_volatile_registers[] =3D =
{
> +       regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits)=
 */
> +       regmap_reg_range(0x40, 0x9c), /* Meter data */
> +};
> +
>  static const struct regmap_access_table s2mpg11_meter_wr_table =3D {
>         .yes_ranges =3D s2mpg11_meter_registers,
>         .n_yes_ranges =3D ARRAY_SIZE(s2mpg11_meter_registers),
> @@ -349,8 +359,8 @@ static const struct regmap_access_table s2mpg11_meter=
_rd_table =3D {
>  };
>
>  static const struct regmap_access_table s2mpg11_meter_volatile_table =3D=
 {
> -       .yes_ranges =3D s2mpg11_meter_ro_registers,
> -       .n_yes_ranges =3D ARRAY_SIZE(s2mpg11_meter_ro_registers),
> +       .yes_ranges =3D s2mpg11_meter_volatile_registers,
> +       .n_yes_ranges =3D ARRAY_SIZE(s2mpg11_meter_volatile_registers),
>  };
>
>  static const struct regmap_config s2mpg11_regmap_config_meter =3D {
>
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
