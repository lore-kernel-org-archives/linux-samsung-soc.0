Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796720148;
	b=v/+0x2EfzcpOuL1wphfZaGP8oKua6muCKwdBozuqfLwYO5uwhcwr2KrXMsmOk1VvwFqd
	 r7qlPlsKEjWSQYu746d6ZMVZ9qErKCzEW1NWetNOT587L0H3+kaGmVfsXBPvMXuAQ8gGK
	 7DBWn1zE6M1zXTFc2GjBWbDifzZSraBpKwExvlfatCW6wdPPySoii/Rw2DSFCk0m2im2t
	 ETCZSW4kxrYgk/Is4Cv9COeUhqgkBFsxlRZGB/VUSTiWs/hpMCRK0XfF8Mr55Q67xjdb/
	 jA1vo6xPXQ10K0kxt1eOq/UBDlKqD2g2VKkmGBfs7F6HzsadpkrYg4IxG7qi8454J2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pYeceiPow2m15YZkAT++TjrfUVWvyknl22GHd+tV6v8=;
	b=xGJ4vPX/7V13bUZHDCHUeLVNHbtHxWOf1YYZ9hU/7bNZXqJJGRme54i3XR4pDvIGjE/I
	 YdRr035q/bpKAA4+OnofLlzvl1ZkvyFGOZeCpWFdr8xMySSFUGJq7anxTqwRFuGwXvaNC
	 yiPmqOvkerWHBFCDjEWKvNY/ExVQThCgRxbCUy1IHRwZxlXPNGvEj+DO7HT4Xh9MtVAi5
	 go8dUYijwG0lqd6AmT2F3sHN0q+6jnV3LnX3p31ZOlVvXRDQaOsuXeQWXJsRe31vsEYHb
	 XUtUokOPZWk75skZFRnBF5Ok3tQ3sk0AYzMXmrPFOCUKSmWPUnSEjI8S8+kJkKURdMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="FkfE1/18";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E674D606A330
	for <linux-samsung-soc@vger.kernel.org>; Tue,  8 Dec 2026 08:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E674D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FkfE1/18
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67be9601f31so3369409d50.3
        for <linux-samsung-soc@vger.kernel.org>; Tue, 08 Dec 2026 00:55:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796720146; cv=none;
        d=google.com; s=arc-20260327;
        b=Nl4tVxK1+WA0KbcHyLl5lA/Av0vJQe618IBTLPlf1QFjEJwPEIvQbmMVg5NwwjDzD0
         m1/Vo36cUST74FpJ93+Hu213tzXs+OeyNJ8Vlek/vK2E2eAT7EkkmarA5ppPhqoPb/HR
         kRRS7VnyiT1PHahULsmuwWKgMd2ip1Ga4sXeFO8o54frmJHQ224kGe2EZPYF4xkIjjIR
         C8Yw3fW/BrPnkgkHCpO933pzM5EG2ukuPQcUFC9MNqOvnO6cP85aNW7KfobGEjKaRoW7
         pgDwpa30GnDNhVSakz9nmItcnyL/XDLBWQdkQDQzCDotvxfJ8N6Qepc16ESdFeeoz5FY
         GTlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pYeceiPow2m15YZkAT++TjrfUVWvyknl22GHd+tV6v8=;
        fh=QEN47P6WkIcQ6U7D71pAwRqoWCwEpMSZZ8JY5sBhCvw=;
        b=g2F8I8o0IQYwFaxImfLF/47HsceKSfcJQd41olhYPsTz7xW8+ZFveiMF+qW74te66z
         onnHsshOgWs101Le1F0yQzCpbu17StZXVXQd0Gd923AQ3R4M1LPExbSDLk5RdIXtf4UK
         vBRz/tBWNPZ7FBFLSsGaK25dcOFaAOUYMVsEZ4L7e8PGsGSUT4JKk6rvkhCXSxBDsTn5
         LC4f+C9jox0HjPcUgRF4F9Ikk6MOa0a4jRkfAS+UOwmbgxbEOHXhzt7NAMe6FZI+eNlS
         FquRnB4t+Eg89vFRM7WLjp9mVGreqGjBZogqewyuKB6FFlX8hzws7VC/U3uTYtjBgdKK
         o2Pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796720146; x=1797324946; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pYeceiPow2m15YZkAT++TjrfUVWvyknl22GHd+tV6v8=;
        b=FkfE1/18xhZkhljXFboroIIdTfr0QT+4qI8KRFXatOpiso6bHPsV3cVP60ORh3oMmV
         3D4G6bo1aNffz/qpW6/GbnW6rn5IBn1OZcKnO7qjNHxf3yBFhJxgB6znkjhbgbVrkWw9
         6cJhbfrxVs/B/Mt7Gx+A5Gw3XWQ7V0Aejt7tU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720146; x=1797324946;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pYeceiPow2m15YZkAT++TjrfUVWvyknl22GHd+tV6v8=;
        b=V3GSZTZQYhle0w4kNs1J4sojaMCGVbtSkd3fdAy71yVXPJ7GWU3e8CKzNHeN0n7sdS
         zhFpDNADkktuilnHvVXJ1ZYb35PQyHA5zkairCxAliHD4II6ZmVJTSq0sbh0KjKsF40k
         eRwYKJfjsHOlpkT+ykC6XQZhWXnIL32KHgzivqoSUbr3CZVw+6McvzhQur3mZ1xMubQz
         4HAIEs6zFacP9gYTx/CkDTZzu7B8XPd5kKKeKO5yujy0IPLPtA4JOhBx7OMltzxNSwLm
         96ak6qr9yi2VOUSzgjHLKVyoK+ilxsmilrfMlpzOntY67EdfOGFWucHQIGSQrf0hfg4d
         f5JQ==
X-Forwarded-Encrypted: i=1; AL+hErHpl2cxgJNl7GCLR9fNPJeS4a+ORYjMfOPl1sRal+oUAHG81pmhNwzpmt4RhHyRCKNV0MHrVmpjQzD8FBcIYDRB2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHyvlxi+AY9qtaPGF0SeP/50CsTufzGZanmsdiRUQWzevQQaUXX
	39fyNyAjPwADi73VOQVxDDMjH92yrq7Lg1/y+Dg+gxL/b/+Di0qo+QfQLXzgJi+zXiZBAsNM+uH
	Yh8Wc+VR5n4E1GYH/dN762isGefb/spS/4ELGdxEw
X-Gm-Gg: AZFdTZcz64T9vynDnwVG2ANzyP1EfWTBep1VXzixO8s0H/f969YFYluKbocnTHmwiVv
	8+x/cwg2R+LcSe7hSGcbiSh3AgR7dQB8XGbkL5QkmyvAjzj2fO059MrCK5hmC3vpgyvcRwqAxPv
	C11o8nrx55MRnhpAWHGoV8YY6LAyAQpv7fANkoOXjjGqdtAu6+nQ0ogSgN2Oh3tmsXHIHLrg9oz
	B7XXwJ3LgL6UkzYw7dyhei103tOh4pVP46/F71SywTHDQltnu97dIk8yMzOf/ETBINbbtplQqCG
	1NSnkDBmxL1El0P71NAXTGDJvquzjNzLINjISDKAvWjwqfUlIow8bY99OmfurEzGAF7iLQF58rF
	t82uUWtLXWvJt9m2SspFLsmF0Wws6gEvezAtR3Q==
X-Received: by 2002:a05:690e:bc6:b0:679:a438:f0b1 with SMTP id
 956f58d0204a3-67f6ec8a1e6mr5498446d50.38.1796720146556; Tue, 08 Dec 2026
 00:55:46 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123072455.2221408-1-wenst@chromium.org>
In-Reply-To: <20261123072455.2221408-1-wenst@chromium.org>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Tue, 8 Dec 2026 17:55:35 +0900
X-Gm-Features: Aa3M54onox1o4vLiXzUPiIlPbPb0BocQnjVWOCOL1lLdsoJj1kHe8yjJUQTGoHE
Message-ID: <CAGXv+5G_jAva0eAC2gJ6ggj9NR-ZWPib1oXrExq6pjOHpBm+AA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/exynos: Set supported modifiers during plane init
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
	Kyungmin Park <kyungmin.park@samsung.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Inki,

Ping?

On Mon, Nov 23, 2026 at 4:25=E2=80=AFPM Chen-Yu Tsai <wenst@chromium.org> w=
rote:
>
> The exynos driver currently checks the modifier in a helper called by
> the plane atomic check helper callback. This check only concerns whether
> the selected plane supports the tiled format or not. This is tied to
> the plane's hardware capability.
>
> Turns out the tiled support was added around the same time modifiers
> were being plumbed through DRM planes. The latter provided a way to
> describe per-plane modifier support.
>
> Add a field to the hardware plane capability struct to allow adding
> an optional list of supported modifiers. This is passed to
> drm_universal_plane_init(). This also allows the core to generate
> and pass to userspace a list of supported modifiers for each plane.
>
> Also provide a .format_mod_supported callback to restrict
> DRM_FORMAT_MOD_SAMSUNG_64_32_TILE to DRM_FORMAT_NV12, matching
> framebuffer_check() so the mixer VP plane does not advertise the tiled
> modifier for DRM_FORMAT_NV21, and validate modifiers against the plane's
> modifier list.
>
> EXYNOS_DRM_PLANE_CAP_TILE and the existing helper are removed, as the
> check is now done by the DRM atomic check.
>
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
> Changes since v1:
> - Add .format_mod_supported callback to restrict
>   DRM_FORMAT_MOD_SAMSUNG_64_32_TILE to DRM_FORMAT_NV12 (Inki)
> - Fix typo in commit message ("down" -> "done")
> ---
>  drivers/gpu/drm/exynos/exynos_drm_drv.h   |  2 +-
>  drivers/gpu/drm/exynos/exynos_drm_plane.c | 49 +++++++++--------------
>  drivers/gpu/drm/exynos/exynos_mixer.c     |  8 +++-
>  3 files changed, 28 insertions(+), 31 deletions(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_drm_drv.h b/drivers/gpu/drm/ex=
ynos/exynos_drm_drv.h
> index b126cd129944..ab0edb826261 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_drv.h
> +++ b/drivers/gpu/drm/exynos/exynos_drm_drv.h
> @@ -92,7 +92,6 @@ struct exynos_drm_plane {
>  #define EXYNOS_DRM_PLANE_CAP_DOUBLE    (1 << 0)
>  #define EXYNOS_DRM_PLANE_CAP_SCALE     (1 << 1)
>  #define EXYNOS_DRM_PLANE_CAP_ZPOS      (1 << 2)
> -#define EXYNOS_DRM_PLANE_CAP_TILE      (1 << 3)
>  #define EXYNOS_DRM_PLANE_CAP_PIX_BLEND (1 << 4)
>  #define EXYNOS_DRM_PLANE_CAP_WIN_BLEND (1 << 5)
>
> @@ -112,6 +111,7 @@ struct exynos_drm_plane_config {
>         const uint32_t *pixel_formats;
>         unsigned int num_pixel_formats;
>         unsigned int capabilities;
> +       const uint64_t *modifiers;
>  };
>
>  /*
> diff --git a/drivers/gpu/drm/exynos/exynos_drm_plane.c b/drivers/gpu/drm/=
exynos/exynos_drm_plane.c
> index 020e8c9cf7de..92ed00e2b6f9 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_plane.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_plane.c
> @@ -8,6 +8,7 @@
>  #include <drm/drm_atomic.h>
>  #include <drm/drm_atomic_helper.h>
>  #include <drm/drm_blend.h>
> +#include <drm/drm_fourcc.h>
>  #include <drm/drm_framebuffer.h>
>  #include <drm/drm_print.h>
>  #include <drm/exynos_drm.h>
> @@ -161,6 +162,23 @@ static void exynos_drm_plane_destroy_state(struct dr=
m_plane *plane,
>         kfree(old_exynos_state);
>  }
>
> +static bool exynos_plane_format_mod_supported(struct drm_plane *plane,
> +                                             u32 format, u64 modifier)
> +{
> +       unsigned int i;
> +
> +       if (modifier =3D=3D DRM_FORMAT_MOD_SAMSUNG_64_32_TILE &&
> +           format !=3D DRM_FORMAT_NV12)
> +               return false;
> +
> +       for (i =3D 0; i < plane->modifier_count; i++) {
> +               if (plane->modifiers[i] =3D=3D modifier)
> +                       return true;
> +       }
> +
> +       return false;
> +}
> +
>  static struct drm_plane_funcs exynos_plane_funcs =3D {
>         .update_plane   =3D drm_atomic_helper_update_plane,
>         .disable_plane  =3D drm_atomic_helper_disable_plane,
> @@ -168,32 +186,9 @@ static struct drm_plane_funcs exynos_plane_funcs =3D=
 {
>         .atomic_create_state =3D exynos_drm_plane_create_state,
>         .atomic_duplicate_state =3D exynos_drm_plane_duplicate_state,
>         .atomic_destroy_state =3D exynos_drm_plane_destroy_state,
> +       .format_mod_supported =3D exynos_plane_format_mod_supported,
>  };
>
> -static int
> -exynos_drm_plane_check_format(const struct exynos_drm_plane_config *conf=
ig,
> -                             struct exynos_drm_plane_state *state)
> -{
> -       struct drm_framebuffer *fb =3D state->base.fb;
> -       struct drm_device *dev =3D fb->dev;
> -
> -       switch (fb->modifier) {
> -       case DRM_FORMAT_MOD_SAMSUNG_64_32_TILE:
> -               if (!(config->capabilities & EXYNOS_DRM_PLANE_CAP_TILE))
> -                       return -ENOTSUPP;
> -               break;
> -
> -       case DRM_FORMAT_MOD_LINEAR:
> -               break;
> -
> -       default:
> -               DRM_DEV_ERROR(dev->dev, "unsupported pixel format modifie=
r");
> -               return -ENOTSUPP;
> -       }
> -
> -       return 0;
> -}
> -
>  static int
>  exynos_drm_plane_check_size(const struct exynos_drm_plane_config *config=
,
>                             struct exynos_drm_plane_state *state)
> @@ -241,10 +236,6 @@ static int exynos_plane_atomic_check(struct drm_plan=
e *plane,
>         /* translate state into exynos_state */
>         exynos_plane_mode_set(exynos_state);
>
> -       ret =3D exynos_drm_plane_check_format(exynos_plane->config, exyno=
s_state);
> -       if (ret)
> -               return ret;
> -
>         ret =3D exynos_drm_plane_check_size(exynos_plane->config, exynos_=
state);
>         return ret;
>  }
> @@ -308,7 +299,7 @@ int exynos_plane_init(struct drm_device *dev,
>                                        &exynos_plane_funcs,
>                                        config->pixel_formats,
>                                        config->num_pixel_formats,
> -                                      NULL, config->type, NULL);
> +                                      config->modifiers, config->type, N=
ULL);
>         if (err) {
>                 DRM_DEV_ERROR(dev->dev, "failed to initialize plane\n");
>                 return err;
> diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exyn=
os/exynos_mixer.c
> index 9b210ff7449f..5da871e5ac9c 100644
> --- a/drivers/gpu/drm/exynos/exynos_mixer.c
> +++ b/drivers/gpu/drm/exynos/exynos_mixer.c
> @@ -93,6 +93,12 @@ static const uint32_t vp_formats[] =3D {
>         DRM_FORMAT_NV21,
>  };
>
> +static const uint64_t vp_modifiers[] =3D {
> +       DRM_FORMAT_MOD_LINEAR,
> +       DRM_FORMAT_MOD_SAMSUNG_64_32_TILE,
> +       DRM_FORMAT_MOD_INVALID
> +};
> +
>  struct mixer_context {
>         struct platform_device *pdev;
>         struct device           *dev;
> @@ -148,8 +154,8 @@ static const struct exynos_drm_plane_config plane_con=
figs[MIXER_WIN_NR] =3D {
>                 .num_pixel_formats =3D ARRAY_SIZE(vp_formats),
>                 .capabilities =3D EXYNOS_DRM_PLANE_CAP_SCALE |
>                                 EXYNOS_DRM_PLANE_CAP_ZPOS |
> -                               EXYNOS_DRM_PLANE_CAP_TILE |
>                                 EXYNOS_DRM_PLANE_CAP_WIN_BLEND,
> +               .modifiers =3D vp_modifiers,
>         },
>  };
>
> --
> 2.56.1.831.g720f3f5937-goog
>
