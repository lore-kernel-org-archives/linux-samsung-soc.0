Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797061257;
	b=W3d9O2gC16jsu2rFH6E0VloI2VKTrDxr27za1zWXeXNKz+XGXSyEAImpcX5LL3xswF1y
	 Cd5wikms6mERQUrtdP75uXrVWLFoIyJlEJXO4Hz/VS7C3em647/yzQG4HSYLw3ExC2tmt
	 komUxxhDA747PsRNFzyRUmPSGrg71+PPu2VCUmca56fPkD+hpfB414H5EuE/Wb9/LqHm5
	 M+zdLIftKIexCLUwyJw+3ru9nKR+nYhBP1F/btoYtY7IL4kjGt3BxE57r2ayASNciVr0J
	 +SPOMYA5UhJI+SgVbgW3JAGg0wObBrVHOdQg7yguupNmMPKDSsb1STvpyErIgHQzntA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=F8/bX3cupbrq8wvrRbiKISbCwLuzcIcjfYQ0szwvLqc=;
	b=f1Wqzlwiy3ZSIY4WGf4i0rZzMYVmf1FsNigiFW7IYBkIKELSpACcagzTECqdjxC3t7PJ
	 1K7Y/Zbv98avZtecg9/XIndlNqZMtF6LxudvRyJ8oODIDIa8QJcJnWl1FyraGOPGJeqfD
	 /FmDonLNUczWOwQjhaucecL3m8XxoRhCZfS5sqAlk4E+Vw9HfmF2+NnOs/edvDtEKgBcv
	 ElFliCgCdjkaNe/oysWjVz7oTX/ithnqOjeIrI1oHrrsUTESjzc9mKV3kQVmohCz5XsY7
	 KmeJatl/P2liaj+/tGeRt9wPBpreqEO4CdQAk/0GgMpgx85JDNlu0XOaGv+vX6WiYEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fS1FcDqf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D898F606A31A
	for <linux-samsung-soc@vger.kernel.org>; Sat, 12 Dec 2026 07:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D898F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fS1FcDqf
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so1595519a12.1
        for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 23:40:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797061255; cv=none;
        d=google.com; s=arc-20260327;
        b=otIv2bwNFJCXXjAFzExhumWZmTkKOzFad4a9dFhjamAXLVsnXy21RPLGoXjF/Ad7eG
         fjLCAL/6hTNUXSz8BmOmKyKWPy0h6oEUp+uocq24Hg0mpDb+IG99+zYiCddNVDScrNRE
         wv1t9I82iQbSPLMC2+jJMPaLJoCf1tqZgB3odGVNrAjhymX2bm+fohjxKq1FMEH1Psn8
         +v0G8dC8FKrH5hm2vSZevpcu4Vbu6EYtQv50jb7TqDw+c82W9qeYap/11yibuB/KDK/p
         KqCBJyHN+sNGockbkRo6S6Eh84/anj6boHzJyJ3wV0WhHTzRoTASpvbisPm11HCGe6Qw
         Ns1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=F8/bX3cupbrq8wvrRbiKISbCwLuzcIcjfYQ0szwvLqc=;
        fh=Ort6nE3P18+SoXbAveV77O6DomRnqTS7jUwgS/j/QZk=;
        b=Izxkti5iiBBsistT+FRv0EG/BCQkeh0N7CpISwcUjUBJmUhyEO+AxEUjLFaQF1SFMx
         Es3MxnFSom5O+X5x3Wze7Cu7x6/ulJZ7qi0kSRcDqrYkIcU7uL5n/JAh9r0lLh7i/WK6
         /D6Qzu0o3gvyF0ryK51hNTOJ7YXeOmovFtr4D23RhEiai6RQOKp2s3l2FfN/hTsccmCh
         3NtuCU3DJ7UYCcz+KOjczUoxPff8tGeGGDWQOUgI3J28zGIOIjnhqu4YwT2TNnnuN9QX
         KpYIRSKlWVBK63PRzDJdy2wWNwiZ4hBYKsn36/t7umhdt8Viaekywp+i+Ukb76Xw2udd
         zvfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797061255; x=1797666055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F8/bX3cupbrq8wvrRbiKISbCwLuzcIcjfYQ0szwvLqc=;
        b=fS1FcDqf4OtFObHsKVIyiMgYAhe56rLgmox+oNCfsX97hSplU9UPJyMUXsNfvnKukX
         hED7q3AQ5IdtjD4nMie+dwIQX7t1G3ktmTRW0ANBTZsRvxyD2IM5VumdRtzCwxiLGeMk
         txnWPZV0hAC3rmi38CEycL/IHlJH5TKDTmT7b9epGBEZpqsiqTvYvXrWwb5c1YMCwCeg
         mDlUAdvSKP9cda8FBo2cATjXZ9mru1U37MMAbF7Kidlw8Jq7CnUPkzkz0BJ3RQHPt6Zo
         tHtyEfTEj7rnZDZvAG8+Ch5eEW+m8RkM9a8nkBo2d5eU5WKj0vFkUD+5wFEVbpwyDj5I
         M2KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797061255; x=1797666055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F8/bX3cupbrq8wvrRbiKISbCwLuzcIcjfYQ0szwvLqc=;
        b=oElJXJD8WGNrbsejQtYCEr7MwlYchFmC01fqFdMKWQe+kIqtN/jOJW5PnUEnXz9Ew6
         Qs0sy/jpfLRpPkVncvBODjZt/5zs8zJh/FpsmFcf2pQ9Ws5IN4qZv/Lp8cTy+OuIpOIM
         K8I+sLxbwYnCqvNEjHvxTuykk5uI6pL+sN+2Gl/HJge72KZOohaoWBupgsdjEpXOxWqB
         aDOLZlGUJeWoQTZgvN0mETlL+I7f57mDNbUq03KxcYSxnMebTDbC6MNvJCBBkHHM1Thy
         2NL/C9A2KNkUXlXPxwoVD9kSs+zg8R6ernxIhPUhZqxbGCu6u3e3SmK74cLBBC3X/i10
         B+hw==
X-Forwarded-Encrypted: i=1; AL+hErHez1jNXCdcC/uEeWX2pGYUYDG/bhSGZBkEesLYlAk3zgYP6ry2fQPsoXKl8VlGpPtNad/26aoyAC/yF4ab36bRzw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEqjmuOB1ax5fu462rDIrGw9MxUUED92iYbgok6MW0j4cxHAuue
	vp+HsT+L7VdcjMbOKw3imJIjbsgltCv0fWPreCNG8XJNWWq3cjPPfjiv/X4DeQgME59IdtI42dw
	ItAiY2LJKdp0fjXVkWMBxLo0NE+WrL0Q=
X-Gm-Gg: AZFdTZdfvR8vTrtJe0gVOUHqRtQUk0PSotKmM7D3QOD3lztGr+PNhlQeUNYqkb6sksf
	XgmWf53ibIpVeI9tFpvf6FaKziazASH7MdWUEscWGYN/uaPARmxPFxNK5eTQEbV9pQO0TudbZ0W
	q9OE7hwN+mdy1i+fm7A19SEdQEGlJK4J5SMf3ywJlR/6uXNSRQy1JjQ5MMgeWtdsxkWV3VbPJ5A
	CUKCyEa5JC9MeSL14RpLTcB8TLH9ic0CRWumlxg3qPH99tZUCMoqZI3ZBkf4aJ493bAsC3nEN1X
	CawF+mdxdMBUyDaxT/CpOELHDSbjbDg8FK2oOgAiwvCow24+g6nV0gNzdO8oVdVz5Xp53hCJiZV
	DTDI5GwxGT7HkQ1AugtvCWUlR7FKbmUBHalhC7t7fO2PfxY1bGi8TkvvEQOX2b9gnuzM5HEG/WA
	riU/EgmZYo9X0G
X-Received: by 2002:a05:6402:3550:b0:6b8:7775:515b with SMTP id
 4fb4d7f45d1cf-6c36bcbd092mr397511a12.8.1797061255037; Fri, 11 Dec 2026
 23:40:55 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261119223849eucas1p1ead1f9ecc9bab76245a4cb6cb91d8e00@eucas1p1.samsung.com>
 <20261119223843.3694307-1-m.szyprowski@samsung.com>
In-Reply-To: <20261119223843.3694307-1-m.szyprowski@samsung.com>
From: Inki Dae <daeinki@gmail.com>
Date: Sat, 12 Dec 2026 16:40:18 +0900
X-Gm-Features: Aa3M54psQuhXi1qnwZhw5pq2V-Xwo6DLmyISV6baOZfi-_UOW3rSNMZxGVuI4Fc
Message-ID: <CAAQKjZPTf9CZB-z3E=7rg4fRGijGARNbBA4LWHEY25jwab63zA@mail.gmail.com>
Subject: Re: [PATCH] drm/exynos: dp: Enable pipe clock from encoder
 enable/disable callbacks
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org, 
	Jingoo Han <jingoohan1@gmail.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Marek,

I've merged this patch into a temporary branch[1]. Since my previous
pull request is still pending, this patch will be included in next
Wednesday's pull request.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/daeinki/drm-exynos.git/=
log/?h=3Dexynos-drm-fixes-next

Thanks,
Inki Dae

2026=EB=85=84 11=EC=9B=94 20=EC=9D=BC (=EA=B8=88) =EC=98=A4=EC=A0=84 7:39, =
Marek Szyprowski <m.szyprowski@samsung.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=
=84=B1:
>
> The FIMD -> DP video (pipe) clock is switched from the analogix_dp
> runtime PM callbacks through plat_data->power_on()/power_off(). This
> only works if the DP device runtime suspends while the encoder is still
> attached to the CRTC, i.e. synchronously from the bridge disable path,
> and runtime resumes from the bridge enable path. Otherwise power_off()
> bails out with -EPERM because encoder->crtc is already NULL, the FIMD
> driver keeps its cached dp_clk_enabled state set, and after FIMD loses
> power during system suspend the clock is never enabled again. Enabling
> the bridge on resume then fails on Exynos5250 Snow:
>
>   exynos-dp 145b0000.dp-controller: Timeout of slave video streamclk ok
>   exynos-dp 145b0000.dp-controller: unable to config video
>   [drm:analogix_dp_bridge_atomic_enable [analogix_dp]] *ERROR* dp commit =
error, ret =3D -110
>   exynos-dp 145b0000.dp-controller: failed to set bridge, retry: 0
>   ...
>   exynos-dp 145b0000.dp-controller: too many times retry set bridge, give=
 it up
>
> This happens whenever the DP device stays runtime active across the
> display disable, for example when runtime PM is blocked by writing "on"
> to its power/control sysfs attribute. Since commit f2b556e3dad6 ("PM:
> runtime: Update last_busy before calling rpm_suspend() in rpm_idle()")
> it also happens by default, because pm_runtime_put_sync() in the bridge
> disable path now only schedules an autosuspend after the 100ms delay and
> the device is runtime suspended only later by
> pm_runtime_force_suspend().
>
> Tie the pipe clock to the display state instead of the DP device power
> state: enable it from the encoder .enable callback and disable it from
> the encoder .disable callback. The atomic helpers call them after the
> CRTC is enabled and before the bridge enable, and after the bridge
> disable and before the CRTC disable, so the FIMD is active, the clock
> is running when the analogix DP configures the video input, and
> encoder->crtc is valid in both cases. This also matches the other Exynos
> DRM drivers, which switch the pipe clock from their enable/disable
> callbacks.
>
> Fixes: 3424e3a4f844 ("drm: bridge: analogix/dp: split exynos dp driver to=
 bridge directory")
> Fixes: 73f613908eb1 ("drm/bridge: analogix_dp: move platform and PHY powe=
r handling into runtime PM")
> Closes: https://lore.kernel.org/all/av9AkwQDhB7O4wgl@google.com/
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
> ---
> This patch has been developed with LLM assistance and have been tested
> on the real Exynos5250-based Snow Chromebook device.
>
> Best regards
> Marek Szyprowski, PhD
> Samsung R&D Institute Poland
> ---
>  drivers/gpu/drm/exynos/exynos_dp.c | 41 +++++++-----------------------
>  1 file changed, 9 insertions(+), 32 deletions(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_dp.c b/drivers/gpu/drm/exynos/=
exynos_dp.c
> index 4db7400c8a23..8beae1132dfa 100644
> --- a/drivers/gpu/drm/exynos/exynos_dp.c
> +++ b/drivers/gpu/drm/exynos/exynos_dp.c
> @@ -32,8 +32,6 @@
>
>  #include "exynos_drm_crtc.h"
>
> -#define to_dp(nm)      container_of(nm, struct exynos_dp_device, nm)
> -
>  struct exynos_dp_device {
>         struct drm_encoder         encoder;
>         struct drm_device          *drm_dev;
> @@ -43,39 +41,20 @@ struct exynos_dp_device {
>         struct analogix_dp_plat_data plat_data;
>  };
>
> -static int exynos_dp_crtc_clock_enable(struct analogix_dp_plat_data *pla=
t_data,
> -                               bool enable)
> -{
> -       struct exynos_dp_device *dp =3D to_dp(plat_data);
> -       struct drm_encoder *encoder =3D &dp->encoder;
> -
> -       if (!encoder->crtc)
> -               return -EPERM;
> -
> -       exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), enable)=
;
> -
> -       return 0;
> -}
> -
> -static int exynos_dp_poweron(struct analogix_dp_plat_data *plat_data)
> -{
> -       return exynos_dp_crtc_clock_enable(plat_data, true);
> -}
> -
> -static int exynos_dp_poweroff(struct analogix_dp_plat_data *plat_data)
> -{
> -       return exynos_dp_crtc_clock_enable(plat_data, false);
> -}
> -
>  static void exynos_dp_mode_set(struct drm_encoder *encoder,
>                                struct drm_display_mode *mode,
>                                struct drm_display_mode *adjusted_mode)
>  {
>  }
>
> -static void exynos_dp_nop(struct drm_encoder *encoder)
> +static void exynos_dp_enable(struct drm_encoder *encoder)
> +{
> +       exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), true);
> +}
> +
> +static void exynos_dp_disable(struct drm_encoder *encoder)
>  {
> -       /* do nothing */
> +       exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), false);
>  }
>
>  static const struct drm_encoder_funcs exynos_dp_encoder_funcs =3D {
> @@ -84,8 +63,8 @@ static const struct drm_encoder_funcs exynos_dp_encoder=
_funcs =3D {
>
>  static const struct drm_encoder_helper_funcs exynos_dp_encoder_helper_fu=
ncs =3D {
>         .mode_set =3D exynos_dp_mode_set,
> -       .enable =3D exynos_dp_nop,
> -       .disable =3D exynos_dp_nop,
> +       .enable =3D exynos_dp_enable,
> +       .disable =3D exynos_dp_disable,
>  };
>
>  static int exynos_dp_bind(struct device *dev, struct device *master, voi=
d *data)
> @@ -170,8 +149,6 @@ static int exynos_dp_probe(struct platform_device *pd=
ev)
>
>         /* The remote port can be either a panel or a bridge */
>         dp->plat_data.dev_type =3D EXYNOS_DP;
> -       dp->plat_data.power_on =3D exynos_dp_poweron;
> -       dp->plat_data.power_off =3D exynos_dp_poweroff;
>         dp->plat_data.ops =3D &exynos_dp_ops;
>
>         dp->adp =3D analogix_dp_probe(dev, &dp->plat_data);
> --
> 2.43.0
>
>
