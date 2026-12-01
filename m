Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138941;
	b=dLgAE3jijhnaL9U8TbzJTwfdB7r4MAUM0CPxDFtGscu6YFXn84HptEO9Jey2o+4/xHwp
	 o3NZmEgPu0yrAok/K/UgBXSNXSq49/2/t00+X71SOegmqY6Mfye8AONlJZw54o4jeG9EI
	 OfsyUceGZopnvhv6eT0LTeBj9PwPR5wNhA3jPborS9mIxuxkSlLbHsDCVhovooGl4wLpU
	 YzLPZRnrTbILGkxOsuX9GHf22N/JpzMF9AwK36knV8/lMrRYVjEVYGPVOl0+7cqgUxD2h
	 ZcUddm4QVitP9KYVBEvIKL4xPBWKT2F/xzxwD+xFroNox8bXFPR0Egv6hPutOYJA45A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vyRyGE/zt+wm6xM6MTwTX9URzZJowFCDWumdq4IQjnw=;
	b=RmIwks9otLDhfaP5VxZqj1xlSXAvci0J6C8+qMACztk0/SVt2xcHU9BreVLYyqNuvLDL
	 eJjlMD1UaJ4DGtMwLL5fw6UYLs6DnGvr5QUHlhhXHwp24mrPDqkPiThgpsyCslQpG0MOE
	 L4a9eZGcBpKfmME8cPZDP50r9i4NPjs6Qr1oRa1AhVhD7PyJd3CIv8gRCPWuIhL64oxrZ
	 rkqQQGPMuFErtRYUWPd90wILUk3oDMHryJEtTvvFGoirNlIPYWDJw1zWsH62LsH5dFtec
	 PLafADK9xF57S0AF5/gf1rOkQAVjKzq5UhqAuB9r7G9/HWv30m61pTcuNB4xJvxzCOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rkjheOkn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5D3606A681
	for <linux-samsung-soc@vger.kernel.org>; Tue,  1 Dec 2026 15:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED5D3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rkjheOkn
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so18691720a12.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 01 Dec 2026 07:29:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138939; cv=none;
        d=google.com; s=arc-20260327;
        b=fqS8L0Uyd4y+tQufWter+Zfx00dCmCsSpGICxJv9Y7wRBkYibsLQ2oSj25pUW0wp6C
         9vOWuWZ3rn8zZz66+ErG7iazYsYVpHfx6RLMguLib0wjqEDwCN5gR+3awAZISH2/BRQe
         kTOiMD/jAOaazPjT/WZbAO0TkqUhydjGHkZxqYFbgi51qmzJrCUf0U2zq9PPVc4vpOZ4
         8mRXisZmz81SsFsG7OaEbRKFNnrCZwvcdpXlfLsuZHoe50V4zq0rUcUia+dEwyOI4Nvc
         Db2ONxQoHW7jaBNfN/UoiF3TWcIiLSm1P+YTunOQPdLAAdUOGonLmx2MHSLMG9nqindl
         kGzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vyRyGE/zt+wm6xM6MTwTX9URzZJowFCDWumdq4IQjnw=;
        fh=rD6g9NIcgBbXKQ5/vDnXshmmQrd1zh6Kzdg13ZBmysc=;
        b=NAwFUjxS34OyYTyILg0GxpHWargd08XtBw2Kk/TytIHW7fRw4KlyVwB6MbKTN8wUQ0
         NHJ5SyutOQHn9V8greeXi8oDN0myu0UMogLKueya9I1Ned45Aj4Ro7bdrTPaZdGxoQvj
         88lci1kXaozOx9r/qqNoKWtBKSdnaCKy1RV1GmTgnvG0Ib1arIV0kxJXqDvF8HywmJn2
         xDmFwGdCB4SF/cKxkEukFhX+7pYwbM/YXDNhRrTrvreVVXzBrG8nwdUmfUiK2WE+KGXw
         UsKXzJ4gsMR/86wmH9jj7FsoAGKLzOwQYN5w6b5ysrdsUpS7+GwFsIDH042C8dOnZ2KI
         cDgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796138939; x=1796743739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vyRyGE/zt+wm6xM6MTwTX9URzZJowFCDWumdq4IQjnw=;
        b=rkjheOknFzIReQT+9Ux0JsTlahP8yprvBJJdO8P79BOHTNLjmybVhZQrojhwgViSps
         Nmz7KLTM1i7wEw4dI3B7Xav3DxKlbUQtew09aH1p5n2EypcaBwr031JwbyaU4aaPc6WP
         ASFiq3/YXuh/d8JPrlRJW/nDkeN3Dv+O14Jkb+I6rMv8mDdmgzaXO1crAy74ITMJcVj/
         Wxc/2+sLSonAbvxx9IddIvxqKS6f0Pz3TXkH5OwqUf7YgKtXeswMEwt72kgs1r2VkejZ
         ZRbIo+wPFOpHyJ5mj54QTcvrtFzwW0kxFjIkWIzqdFMPa90S/eFEwEzmqOMWiYbdLPVe
         3tew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138939; x=1796743739;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vyRyGE/zt+wm6xM6MTwTX9URzZJowFCDWumdq4IQjnw=;
        b=MOJZoBBfo4aNzmjgAEGyrjiZ0TBS4VYYnVkjRPKf8UyOHgG8GfK2HRV/u4wgVEWDfR
         Nb5VQg6sEgeHRh0jHd+ulgH8nz+vkkawFVroaMXAbJ1SRF+mRQYlpuvm5/YL3oY8+xn5
         lFsZxRH5MA9/0lWqq0RP0BYnxs/Igjl+v729s19Da7uy8W+HFWGo99TMETd3cno1ldc1
         H8v/cOFcbt7HmeWa3qtjMo1MnU6jfHpJaoCq5GMsmyhSXSHNO/l8P7K0FuBpDKpQ4IeH
         RR6yc1UdoyTHr0Zjk/U55EI47fB3qvpmbMMWJ7laLBu0J6gbRxdp4cyfOKkWzKgSxGef
         G3rQ==
X-Forwarded-Encrypted: i=1; AL+hErGMqJWss6djTH0Eq38sCOoaRWM/OcNQmO8JKbrUzj0/V4tLmuxM2kGr1kSnr3r5bKjeWRaZgHOatk0oXrDXL9+gsQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9t22F9OB7pyEOmw94HAvIdNTA0aPgnjKrLHTRfZrxwy+Y6Nykm
	Nkm9PTNovN3qbxPyMqX9u5b04amiQOCYYGnZ/T4dQ6ScgBwH9KpPQzBF1PVlfFlbGyIEMIi4qr3
	YYrA6afmKuh0Ic3qgRtSRtAHGLWy4Iw9PwFcpYEnDCg==
X-Gm-Gg: AZFdTZcglzw1CoyEA3rRUlsjLUMY5RafWKB+fcZ99AIYxp3IdUYbV6iR7nKeTZA3Qc2
	WqAJ2pzyZeKpTjgVLuPrDgP4X2/Isehh3slwoEZqUjsP8hefbdMCYmnKJw/PO/LNCiNMhRaMcrJ
	DTMlyw1bivpxg22n7M3fWTYQC/VZpMLD0JT+RokQmSP1sJSQoGf6tdUUbqCm5+Q5JD70jLKetOl
	Nj+lYkWDrkUSzgbY8Ccrjl8hFdDEdvsYNRJiWhOq1FBXZjP9NJTunteK/yJUg7+F2F12tNpPmD+
	FrH4lsN2cmk//TtRBiLZX6485uyn9RtCL60Gw5ikJQQjwIjSLB34dU+2I7CqY8HT70M/SKtWLJU
	ee1moLJPb9+FEQoUzWFVmNBwcDiRyK9h9fCA1bUfGt80FM1sHJutSBDTJSBfL4YfwciF0IBo=
X-Received: by 2002:a05:6402:444b:b0:6bc:3179:8ed4 with SMTP id
 4fb4d7f45d1cf-6bc31798f44mr2606133a12.17.1796138939314; Tue, 01 Dec 2026
 07:28:59 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org> <20261127-gs101-ufs-phy-oob-v1-2-144b0e04c3a8@linaro.org>
In-Reply-To: <20261127-gs101-ufs-phy-oob-v1-2-144b0e04c3a8@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Tue, 1 Dec 2026 15:28:46 +0000
X-Gm-Features: Aa3M54rizXDwuT8dl1rCUHucBaVd9vZKTkNT5MfT1FnSFnOMQHCv2Gqld6M1yMc
Message-ID: <CADrjBPo93KmOY4w9h9qVW342S8oEHknE4dpmZvqKUP=F3vbVfQ@mail.gmail.com>
Subject: Re: [PATCH 2/3] phy: samsung-ufs: embed cfgs arrays in drvdata
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 27 Nov 2026 at 10:40, Andr=C3=A9 Draszik <andre.draszik@linaro.org>=
 wrote:
>
> Each SoC keeps the pointers to its calibration tables in a separate
> array, and gs101 keeps the pointers to its hibern8 tables in a second
> one. struct samsung_ufs_phy_drvdata refers to these arrays using a
> plain pointer, which samsung_ufs_phy_probe() copies into struct
> samsung_ufs_phy.
>
> A plain pointer doesn't carry the number of elements, so neither the
> compiler nor CONFIG_UBSAN_BOUNDS can check the index used with it. In
> particular, nothing ensures that the gs101 hibern8 array has an element
> for both CFG_POST_HIBERN8_ENTER and CFG_PRE_HIBERN8_EXIT, as only its
> initialisers determine its size. In addition, the arrays are never
> modified, but are placed in .data, because the pointers they contain
> aren't const.
>
> Embed both arrays in struct samsung_ufs_phy_drvdata instead, with
> CFG_TAG_MAX and the new CFG_HIBERN8_MAX elements respectively. This
> makes the number of elements part of the type, moves the pointers into
> .rodata together with the rest of the const driver data, and removes
> one level of indirection. Drop the copies from struct samsung_ufs_phy,
> as the driver data is reachable from there.
>
> The hibern8 array now exists for all SoCs, so test the selected table
> instead of the array in samsung_ufs_phy_notify_state(). SoCs without
> hibern8 tables still return 0 without waiting for CDR lock. They now
> return -EINVAL for a state other than PHY_UFS_HIBERN8_ENTER and
> PHY_UFS_HIBERN8_EXIT, as gs101 does already, but enum phy_ufs_state
> has no other value.
>
> On arm64 (non-debug build), embedding the arrays shrinks
> phy-exynos-ufs.o by 48 bytes overall (.text -32, .data -176,
> .rodata +160).
>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/phy/samsung/phy-exynos7-ufs.c        | 12 +++++-------
>  drivers/phy/samsung/phy-exynosautov9-ufs.c   | 10 ++++------
>  drivers/phy/samsung/phy-exynosautov920-ufs.c | 12 +++++-------
>  drivers/phy/samsung/phy-fsd-ufs.c            | 12 +++++-------
>  drivers/phy/samsung/phy-gs101-ufs.c          | 22 +++++++++-------------
>  drivers/phy/samsung/phy-samsung-ufs.c        | 15 ++++++---------
>  drivers/phy/samsung/phy-samsung-ufs.h        |  7 +++----
>  7 files changed, 37 insertions(+), 53 deletions(-)
>
> diff --git a/drivers/phy/samsung/phy-exynos7-ufs.c b/drivers/phy/samsung/=
phy-exynos7-ufs.c
> index 15eec1d9e0e0..ea3951ca1331 100644
> --- a/drivers/phy/samsung/phy-exynos7-ufs.c
> +++ b/drivers/phy/samsung/phy-exynos7-ufs.c
> @@ -62,18 +62,16 @@ static const struct samsung_ufs_phy_cfg exynos7_post_=
pwr_hs_cfg[] =3D {
>         END_UFS_PHY_CFG
>  };
>
> -static const struct samsung_ufs_phy_cfg *exynos7_ufs_phy_cfgs[CFG_TAG_MA=
X] =3D {
> -       [CFG_PRE_INIT]          =3D exynos7_pre_init_cfg,
> -       [CFG_PRE_PWR_HS]        =3D exynos7_pre_pwr_hs_cfg,
> -       [CFG_POST_PWR_HS]       =3D exynos7_post_pwr_hs_cfg,
> -};
> -
>  static const char * const exynos7_ufs_phy_clks[] =3D {
>         "tx0_symbol_clk", "rx0_symbol_clk", "rx1_symbol_clk", "ref_clk",
>  };
>
>  const struct samsung_ufs_phy_drvdata exynos7_ufs_phy =3D {
> -       .cfgs =3D exynos7_ufs_phy_cfgs,
> +       .cfgs =3D {
> +               [CFG_PRE_INIT]          =3D exynos7_pre_init_cfg,
> +               [CFG_PRE_PWR_HS]        =3D exynos7_pre_pwr_hs_cfg,
> +               [CFG_POST_PWR_HS]       =3D exynos7_post_pwr_hs_cfg,
> +       },
>         .isol =3D {
>                 .offset =3D EXYNOS7_EMBEDDED_COMBO_PHY_CTRL,
>                 .mask =3D EXYNOS7_EMBEDDED_COMBO_PHY_CTRL_MASK,
> diff --git a/drivers/phy/samsung/phy-exynosautov9-ufs.c b/drivers/phy/sam=
sung/phy-exynosautov9-ufs.c
> index 9c3e030f07ba..00b8eabd3cf2 100644
> --- a/drivers/phy/samsung/phy-exynosautov9-ufs.c
> +++ b/drivers/phy/samsung/phy-exynosautov9-ufs.c
> @@ -52,17 +52,15 @@ static const struct samsung_ufs_phy_cfg exynosautov9_=
pre_pwr_hs_cfg[] =3D {
>         END_UFS_PHY_CFG,
>  };
>
> -static const struct samsung_ufs_phy_cfg *exynosautov9_ufs_phy_cfgs[CFG_T=
AG_MAX] =3D {
> -       [CFG_PRE_INIT]          =3D exynosautov9_pre_init_cfg,
> -       [CFG_PRE_PWR_HS]        =3D exynosautov9_pre_pwr_hs_cfg,
> -};
> -
>  static const char * const exynosautov9_ufs_phy_clks[] =3D {
>         "ref_clk",
>  };
>
>  const struct samsung_ufs_phy_drvdata exynosautov9_ufs_phy =3D {
> -       .cfgs =3D exynosautov9_ufs_phy_cfgs,
> +       .cfgs =3D {
> +               [CFG_PRE_INIT]          =3D exynosautov9_pre_init_cfg,
> +               [CFG_PRE_PWR_HS]        =3D exynosautov9_pre_pwr_hs_cfg,
> +       },
>         .isol =3D {
>                 .offset =3D EXYNOSAUTOV9_EMBEDDED_COMBO_PHY_CTRL,
>                 .mask =3D EXYNOSAUTOV9_EMBEDDED_COMBO_PHY_CTRL_MASK,
> diff --git a/drivers/phy/samsung/phy-exynosautov920-ufs.c b/drivers/phy/s=
amsung/phy-exynosautov920-ufs.c
> index 21ef79c42f95..7cf229b2b261 100644
> --- a/drivers/phy/samsung/phy-exynosautov920-ufs.c
> +++ b/drivers/phy/samsung/phy-exynosautov920-ufs.c
> @@ -144,18 +144,16 @@ int exynosautov920_ufs_phy_wait_cdr_lock(struct phy=
 *phy, u8 lane)
>         return -ETIMEDOUT;
>  }
>
> -static const struct samsung_ufs_phy_cfg *exynosautov920_ufs_phy_cfgs[CFG=
_TAG_MAX] =3D {
> -       [CFG_PRE_INIT]          =3D exynosautov920_pre_init_cfg,
> -       [CFG_PRE_PWR_HS]        =3D exynosautov920_pre_pwr_hs_cfg,
> -       [CFG_POST_PWR_HS]       =3D exynosautov920_post_pwr_hs_cfg,
> -};
> -
>  static const char * const exynosautov920_ufs_phy_clks[] =3D {
>         "ref_clk",
>  };
>
>  const struct samsung_ufs_phy_drvdata exynosautov920_ufs_phy =3D {
> -       .cfgs =3D exynosautov920_ufs_phy_cfgs,
> +       .cfgs =3D {
> +               [CFG_PRE_INIT]          =3D exynosautov920_pre_init_cfg,
> +               [CFG_PRE_PWR_HS]        =3D exynosautov920_pre_pwr_hs_cfg=
,
> +               [CFG_POST_PWR_HS]       =3D exynosautov920_post_pwr_hs_cf=
g,
> +       },
>         .isol =3D {
>                 .offset =3D EXYNOSAUTOV920_EMBEDDED_COMBO_PHY_CTRL,
>                 .mask =3D EXYNOSAUTOV920_EMBEDDED_COMBO_PHY_CTRL_MASK,
> diff --git a/drivers/phy/samsung/phy-fsd-ufs.c b/drivers/phy/samsung/phy-=
fsd-ufs.c
> index f2361746db0e..d02742289654 100644
> --- a/drivers/phy/samsung/phy-fsd-ufs.c
> +++ b/drivers/phy/samsung/phy-fsd-ufs.c
> @@ -40,18 +40,16 @@ static const struct samsung_ufs_phy_cfg fsd_post_pwr_=
hs_cfg[] =3D {
>         END_UFS_PHY_CFG
>  };
>
> -static const struct samsung_ufs_phy_cfg *fsd_ufs_phy_cfgs[CFG_TAG_MAX] =
=3D {
> -       [CFG_PRE_INIT]          =3D fsd_pre_init_cfg,
> -       [CFG_PRE_PWR_HS]        =3D fsd_pre_pwr_hs_cfg,
> -       [CFG_POST_PWR_HS]       =3D fsd_post_pwr_hs_cfg,
> -};
> -
>  static const char * const fsd_ufs_phy_clks[] =3D {
>         "ref_clk",
>  };
>
>  const struct samsung_ufs_phy_drvdata fsd_ufs_phy =3D {
> -       .cfgs =3D fsd_ufs_phy_cfgs,
> +       .cfgs =3D {
> +               [CFG_PRE_INIT]          =3D fsd_pre_init_cfg,
> +               [CFG_PRE_PWR_HS]        =3D fsd_pre_pwr_hs_cfg,
> +               [CFG_POST_PWR_HS]       =3D fsd_post_pwr_hs_cfg,
> +       },
>         .isol =3D {
>                 .offset =3D FSD_EMBEDDED_COMBO_PHY_CTRL,
>                 .mask =3D FSD_EMBEDDED_COMBO_PHY_CTRL_MASK,
> diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/ph=
y-gs101-ufs.c
> index d4af94f3fed4..5b6dca37b5a3 100644
> --- a/drivers/phy/samsung/phy-gs101-ufs.c
> +++ b/drivers/phy/samsung/phy-gs101-ufs.c
> @@ -131,17 +131,6 @@ static const struct samsung_ufs_phy_cfg tensor_gs101=
_pre_h8_exit[] =3D {
>         END_UFS_PHY_CFG,
>  };
>
> -static const struct samsung_ufs_phy_cfg *tensor_gs101_ufs_phy_cfgs[CFG_T=
AG_MAX] =3D {
> -       [CFG_PRE_INIT]          =3D tensor_gs101_pre_init_cfg,
> -       [CFG_PRE_PWR_HS]        =3D tensor_gs101_pre_pwr_hs_config,
> -       [CFG_POST_PWR_HS]       =3D tensor_gs101_post_pwr_hs_config,
> -};
> -
> -static const struct samsung_ufs_phy_cfg *tensor_gs101_hibern8_cfgs[] =3D=
 {
> -       [CFG_POST_HIBERN8_ENTER]        =3D tensor_gs101_post_h8_enter,
> -       [CFG_PRE_HIBERN8_EXIT]          =3D tensor_gs101_pre_h8_exit,
> -};
> -
>  static const char * const tensor_gs101_ufs_phy_clks[] =3D {
>         "ref_clk",
>  };
> @@ -197,8 +186,15 @@ static int gs101_phy_wait_for_cdr_lock(struct phy *p=
hy, u8 lane)
>  }
>
>  const struct samsung_ufs_phy_drvdata tensor_gs101_ufs_phy =3D {
> -       .cfgs =3D tensor_gs101_ufs_phy_cfgs,
> -       .cfgs_hibern8 =3D tensor_gs101_hibern8_cfgs,
> +       .cfgs =3D {
> +               [CFG_PRE_INIT]          =3D tensor_gs101_pre_init_cfg,
> +               [CFG_PRE_PWR_HS]        =3D tensor_gs101_pre_pwr_hs_confi=
g,
> +               [CFG_POST_PWR_HS]       =3D tensor_gs101_post_pwr_hs_conf=
ig,
> +       },
> +       .cfgs_hibern8 =3D {
> +               [CFG_POST_HIBERN8_ENTER]        =3D tensor_gs101_post_h8_=
enter,
> +               [CFG_PRE_HIBERN8_EXIT]          =3D tensor_gs101_pre_h8_e=
xit,
> +       },
>         .isol =3D {
>                 .offset =3D TENSOR_GS101_PHY_CTRL,
>                 .mask =3D TENSOR_GS101_PHY_CTRL_MASK,
> diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/=
phy-samsung-ufs.c
> index 56c2fa53bf77..4f2db2ca83c0 100644
> --- a/drivers/phy/samsung/phy-samsung-ufs.c
> +++ b/drivers/phy/samsung/phy-samsung-ufs.c
> @@ -76,7 +76,6 @@ int samsung_ufs_phy_wait_for_lock_acq(struct phy *phy, =
u8 lane)
>  static int samsung_ufs_phy_calibrate(struct phy *phy)
>  {
>         struct samsung_ufs_phy *ufs_phy =3D get_samsung_ufs_phy(phy);
> -       const struct samsung_ufs_phy_cfg * const *cfgs =3D ufs_phy->cfgs;
>         const struct samsung_ufs_phy_cfg *cfg;
>         int err =3D 0;
>         int i;
> @@ -87,7 +86,7 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
>                 return -EINVAL;
>         }
>
> -       cfg =3D cfgs[ufs_phy->ufs_phy_state];
> +       cfg =3D ufs_phy->drvdata->cfgs[ufs_phy->ufs_phy_state];
>         if (!cfg)
>                 goto out;
>
> @@ -223,16 +222,16 @@ static int samsung_ufs_phy_notify_state(struct phy =
*phy,
>         const struct samsung_ufs_phy_cfg *cfg;
>         int i, err =3D -EINVAL;
>
> -       if (!ufs_phy->cfgs_hibern8)
> -               return 0;
> -
>         if (state.ufs_state =3D=3D PHY_UFS_HIBERN8_ENTER)
> -               cfg =3D ufs_phy->cfgs_hibern8[CFG_POST_HIBERN8_ENTER];
> +               cfg =3D ufs_phy->drvdata->cfgs_hibern8[CFG_POST_HIBERN8_E=
NTER];
>         else if (state.ufs_state =3D=3D PHY_UFS_HIBERN8_EXIT)
> -               cfg =3D ufs_phy->cfgs_hibern8[CFG_PRE_HIBERN8_EXIT];
> +               cfg =3D ufs_phy->drvdata->cfgs_hibern8[CFG_PRE_HIBERN8_EX=
IT];
>         else
>                 goto err_out;
>
> +       if (!cfg)
> +               return 0;
> +
>         for_each_phy_cfg(cfg) {
>                 for_each_phy_lane(ufs_phy, i) {
>                         samsung_ufs_phy_config(ufs_phy, cfg, i);
> @@ -324,8 +323,6 @@ static int samsung_ufs_phy_probe(struct platform_devi=
ce *pdev)
>         drvdata =3D match->data;
>         phy->dev =3D dev;
>         phy->drvdata =3D drvdata;
> -       phy->cfgs =3D drvdata->cfgs;
> -       phy->cfgs_hibern8 =3D drvdata->cfgs_hibern8;
>         memcpy(&phy->isol, &drvdata->isol, sizeof(phy->isol));
>
>         if (!of_property_read_u32_index(dev->of_node, "samsung,pmu-syscon=
", 1,
> diff --git a/drivers/phy/samsung/phy-samsung-ufs.h b/drivers/phy/samsung/=
phy-samsung-ufs.h
> index f2c2e744e5ba..f9680915545a 100644
> --- a/drivers/phy/samsung/phy-samsung-ufs.h
> +++ b/drivers/phy/samsung/phy-samsung-ufs.h
> @@ -95,6 +95,7 @@ enum {
>  enum {
>         CFG_POST_HIBERN8_ENTER,
>         CFG_PRE_HIBERN8_EXIT,
> +       CFG_HIBERN8_MAX,
>  };
>
>  struct samsung_ufs_phy_cfg {
> @@ -112,8 +113,8 @@ struct samsung_ufs_phy_pmu_isol {
>  };
>
>  struct samsung_ufs_phy_drvdata {
> -       const struct samsung_ufs_phy_cfg **cfgs;
> -       const struct samsung_ufs_phy_cfg **cfgs_hibern8;
> +       const struct samsung_ufs_phy_cfg *cfgs[CFG_TAG_MAX];
> +       const struct samsung_ufs_phy_cfg *cfgs_hibern8[CFG_HIBERN8_MAX];
>         struct samsung_ufs_phy_pmu_isol isol;
>         const char * const *clk_list;
>         int num_clks;
> @@ -129,8 +130,6 @@ struct samsung_ufs_phy {
>         struct regmap *reg_pmu;
>         struct clk_bulk_data *clks;
>         const struct samsung_ufs_phy_drvdata *drvdata;
> -       const struct samsung_ufs_phy_cfg * const *cfgs;
> -       const struct samsung_ufs_phy_cfg * const *cfgs_hibern8;
>         struct samsung_ufs_phy_pmu_isol isol;
>         u8 lane_cnt;
>         int ufs_phy_state;
>
> --
> 2.56.1.839.g22a8290db9-goog
>
