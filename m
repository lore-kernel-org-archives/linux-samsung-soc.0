Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797060316;
	b=ZEj86tRjU3M23pHL/NsXWRPNPZzcCWBiJojBRV3H3fck1iplxjrVru2QMt+WO1L1I5Ok
	 UBIK5RLWeYPo1Gr9dtsFcS7rq1ApulMjlCqgeHExIX7wMLpP9infJD+Nt2xBcBCglXva7
	 jhcevXl8bdzsrK6Rhl2j4MZXPRctBzVg6bpRmmskUk0YWTLi6Dz3O4wbFZ8d3HNfRR3Gl
	 QyzcPDjp3hYLxs/gUtGdByDdpdqRKbUYpeDCdiSMy8R4xkLCITiCulZ/ufn16ccntweqw
	 wysjOWWDM0d07LVf24xWc1ymCCKqWKR/y6MswBiYG582iNoR7visVxQwC8mst/EewSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DOlpALLevCY3aj+UgHnrtzArCLk/sKGVTj1hEZyTBN0=;
	b=LHwlDO5sXICefZC2EU4+pRVTAKr+Rdu3KUBg6K4o3ey2qmQzxcnyHr0+ZlIbVJnrO5qK
	 0fPbWdKaHbfxaE8F+VxeTV95z80DYqGKRlaTlYJ00mBrmwA2UvHjoImdC7Js6IjVahjKm
	 gWRHc8SJiRgaYKgYDCAb2Etr7NQwOgD2zushTCC83rUPudSWt0ASknDmnVrSukGZxxzMu
	 /TP0eU8XR7i01AjY3zTXqx8ElCcikZ2MYaqUPsU73MG5qtxrRkNvDnVI9x92P/8ugB2vP
	 osPpaxyp8zroylZ43mXE2RoR7WVfO0kzAHEqYFCfIAHA72tP2/aOrBSHUFMMsPhHOBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9Mg4AeN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9E4606A31A
	for <linux-samsung-soc@vger.kernel.org>; Sat, 12 Dec 2026 07:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D9E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9Mg4AeN
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so1908208a12.2
        for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 23:25:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797060315; cv=none;
        d=google.com; s=arc-20260327;
        b=q7PC3+PzSOjZ/+eas5Koc5P12zIBLBkIqTb3DZ+Q3HX2Wrdp4JK4j8fDCIDZBa3hPv
         bJKlt4yQutdOP7gIhskIPmvx/ko1/Fp4TDQtcZ7PR9yJ//yCQv8n69vnqLW/0yNGMJ1k
         0+H2BjE5p7nZQ49ZW8n70R00lSdBv8uz8CEBIGxcQkhmElcZXEe8P/LHNlHMNdvbQRR8
         l94BqkeYMo/FfkwwmlvY8QT9k/IhMFtqqk9evGhkcxKgayIU+95PPC6c0X1YURf9TGTZ
         TXgjszwnIlXQ/Zz70ZEScOodzL2iJoRJ7AIQwzt9zu2/ZS0OApnS4TDG4v5+QumE2gVD
         xTsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DOlpALLevCY3aj+UgHnrtzArCLk/sKGVTj1hEZyTBN0=;
        fh=iQeu8xCnwymnABzqi0n6JdDsApKoT03mTnHzxd6H8uc=;
        b=SnO8NlWi6PbQvvq3J98QIIXBINB/gffbsmNU87S6gaM8EGX9r2MPxZ5w8XrsGr4ooP
         zbdl9SM9QtZCaruJx18MGy4WKwAkNZpLwDjbcbN5hZLN9WvzyCWBdw7m13YjvZFJCe+n
         OcpEFxi65M7GC/G8Umzy7VAkr9sB/Ke8enlmKKq15+k44StGqc32+JzTCVYjCvthcQiv
         Akln0cz2psmTAAMr3gvQ28cjhwEhWe0PTaj2SVbVgp4jB8+1IQreyIoxNoZ7mGWnryW2
         acUbszSoOHHprLpYklhUaG8cL4asfIO934eQmFVxHMoQyAIUohv8VWF/YIk+bRhITjFe
         A/YA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797060315; x=1797665115; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DOlpALLevCY3aj+UgHnrtzArCLk/sKGVTj1hEZyTBN0=;
        b=t9Mg4AeNAMAxhAHGhJu3eWoiIKviIu04ps6Q9x2tbLJmC0UhI04pIvuzdoWTdVb5Yz
         fiK19GnTAsBUvI8qTdoB4B8Bq3W2uC5PjtUgELomnBPk1EbWRnyEhutbJvV9qiPXknSZ
         08UEDohsetlSq0gvFvyHhWYxaXzVIEXNCvI149j+AvSMkTJnDfKKhR4lMTXo7TbKSz/j
         lOT5sdg76h2OvXlCFyV0IPHLiFSrYlhkihimkk39ESUEoNTCQ78nFB5lBp5Wtl5sc3l3
         y6R9VlyEiH5noGSjEdH62soMceGcpQnCx7IKorJBYw+17BrzMOgZ0z+tkk/qPJ+cmICZ
         Nu8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797060315; x=1797665115;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DOlpALLevCY3aj+UgHnrtzArCLk/sKGVTj1hEZyTBN0=;
        b=HdJynfhEC8dA/z7rqAKTHZG+Am00QtG6jQ+/80enGPE3Hv8UNoXTu6YilMSBBvsdu9
         rQUpkwN1DcEC+EHGHIRmVP3T0tBjCSxCmNOWtd1oMIIfeMbplrGWLxW03RVIv02nPoUa
         IyostDWpB4gSnm+x5WJBgJrG/3Y+ui0vmvKAwXCpxtI6HmuYjVYcIVKwZSJoqYo8Mrpj
         3HI99r8bhcQ5BHxl2ZQUmE7X7zGBOJd/x6GHuTIUx7F8w26d6yxti/SBvxkyLzStYNck
         Y9NyNEbBCle+CUZmen6ecjTzsPsD0mhUDIZY60sq2vUQcnvk7QmJS6H5QVZh9Lc7F1HZ
         XbKw==
X-Forwarded-Encrypted: i=1; AL+hErG/+VZ0G1jhXH3Oeb2lxl63Zi6N2w/5VFi2gD0VUiVA2OXeKexzqKGguwuzPYMPEc7Bt1N+YF8D0fKhRZTH0OfEQw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFCB6dn5TkvdocKbIcMoJskMuBR7nd1g2QGHsWaQ/FNP4ix4O7S
	jwHxDUFm8hoAyqzvmDkvrMuXBrGKslSIHfQxuKYjgWWKPe2jHHTiJ9yr1Q/J/LWmUNH74MQYonE
	/9D6A9fsANggLDTYJQixNfDn8Sz/QJR4=
X-Gm-Gg: AZFdTZfHcd2VSVetUqGnHYpshodT1E2F3CKMbMybZAoIzOQeGS1x/M9jOgmJFXHEXkD
	QK1JBQqDkDk5vy3u836pK7pY7zCm9Q3mh6a0y4hM+HRPnppEmdMQt3m9gnATM9lQwDKfI4lxMCv
	L3mPufX70lOaeKbRLpJRbRGu4hJ3u0f+IxechF3MvPLVpfgSbr3bFMslUFfd63VUc5WEti8OY0e
	BG4ZGUe6AWOIpIub6CdhFNVkQAB/zKqj+mfovt6FpMGv/axGVL1ooRxrzlrr46QcLMZtEHpuPW+
	s/d2dWE1zlxtJA5/wvAOajrtFN1+ARJZc2usH1/4ldLM4tVxAi8nzfOGO8LFXwBbWQaImMBZP5t
	p2MxfsJEVWUrvf4TyUjGieSvvKeoVOcMh8LVazJDTUK0mpPaBllOnTI9CGJQpcpdrUjc=
X-Received: by 2002:a05:6402:2790:b0:6b7:bffa:6f24 with SMTP id
 4fb4d7f45d1cf-6c3656f3703mr435074a12.0.1797060314619; Fri, 11 Dec 2026
 23:25:14 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123072455.2221408-1-wenst@chromium.org> <CAGXv+5G_jAva0eAC2gJ6ggj9NR-ZWPib1oXrExq6pjOHpBm+AA@mail.gmail.com>
In-Reply-To: <CAGXv+5G_jAva0eAC2gJ6ggj9NR-ZWPib1oXrExq6pjOHpBm+AA@mail.gmail.com>
From: Inki Dae <daeinki@gmail.com>
Date: Sat, 12 Dec 2026 16:24:38 +0900
X-Gm-Features: Aa3M54qZtxseT-sJKv9xuq2pzLPR7BVw0sc8rFAEIcnyjMTW7DovBiuCTQEuRvE
Message-ID: <CAAQKjZO7eiDjwmq3WVSWNAJkAvWkmgohF=HF+2uibDPVV3FEZA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/exynos: Set supported modifiers during plane init
To: Chen-Yu Tsai <wenst@chromium.org>
Cc: Seung-Woo Kim <sw0312.kim@samsung.com>, Kyungmin Park <kyungmin.park@samsung.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

2026=EB=85=84 12=EC=9B=94 8=EC=9D=BC (=ED=99=94) =EC=98=A4=ED=9B=84 5:55, C=
hen-Yu Tsai <wenst@chromium.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> Inki,
>
> Ping?

Thank you for addressing my previous review comments.

Merged the patch into the branch below,
https://git.kernel.org/pub/scm/linux/kernel/git/daeinki/drm-exynos.git/log/=
?h=3Dexynos-drm-next

Thanks,
Inki Dae

>
> On Mon, Nov 23, 2026 at 4:25=E2=80=AFPM Chen-Yu Tsai <wenst@chromium.org>=
 wrote:
> >
> > The exynos driver currently checks the modifier in a helper called by
> > the plane atomic check helper callback. This check only concerns whethe=
r
> > the selected plane supports the tiled format or not. This is tied to
> > the plane's hardware capability.
> >
> > Turns out the tiled support was added around the same time modifiers
> > were being plumbed through DRM planes. The latter provided a way to
> > describe per-plane modifier support.
> >
> > Add a field to the hardware plane capability struct to allow adding
> > an optional list of supported modifiers. This is passed to
> > drm_universal_plane_init(). This also allows the core to generate
> > and pass to userspace a list of supported modifiers for each plane.
> >
> > Also provide a .format_mod_supported callback to restrict
> > DRM_FORMAT_MOD_SAMSUNG_64_32_TILE to DRM_FORMAT_NV12, matching
> > framebuffer_check() so the mixer VP plane does not advertise the tiled
> > modifier for DRM_FORMAT_NV21, and validate modifiers against the plane'=
s
> > modifier list.
> >
> > EXYNOS_DRM_PLANE_CAP_TILE and the existing helper are removed, as the
> > check is now done by the DRM atomic check.
> >
> > Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> > ---
> > Changes since v1:
> > - Add .format_mod_supported callback to restrict
> >   DRM_FORMAT_MOD_SAMSUNG_64_32_TILE to DRM_FORMAT_NV12 (Inki)
> > - Fix typo in commit message ("down" -> "done")
> > ---
> >  drivers/gpu/drm/exynos/exynos_drm_drv.h   |  2 +-
> >  drivers/gpu/drm/exynos/exynos_drm_plane.c | 49 +++++++++--------------
> >  drivers/gpu/drm/exynos/exynos_mixer.c     |  8 +++-
> >  3 files changed, 28 insertions(+), 31 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/exynos/exynos_drm_drv.h b/drivers/gpu/drm/=
exynos/exynos_drm_drv.h
> > index b126cd129944..ab0edb826261 100644
> > --- a/drivers/gpu/drm/exynos/exynos_drm_drv.h
> > +++ b/drivers/gpu/drm/exynos/exynos_drm_drv.h
> > @@ -92,7 +92,6 @@ struct exynos_drm_plane {
> >  #define EXYNOS_DRM_PLANE_CAP_DOUBLE    (1 << 0)
> >  #define EXYNOS_DRM_PLANE_CAP_SCALE     (1 << 1)
> >  #define EXYNOS_DRM_PLANE_CAP_ZPOS      (1 << 2)
> > -#define EXYNOS_DRM_PLANE_CAP_TILE      (1 << 3)
> >  #define EXYNOS_DRM_PLANE_CAP_PIX_BLEND (1 << 4)
> >  #define EXYNOS_DRM_PLANE_CAP_WIN_BLEND (1 << 5)
> >
> > @@ -112,6 +111,7 @@ struct exynos_drm_plane_config {
> >         const uint32_t *pixel_formats;
> >         unsigned int num_pixel_formats;
> >         unsigned int capabilities;
> > +       const uint64_t *modifiers;
> >  };
> >
> >  /*
> > diff --git a/drivers/gpu/drm/exynos/exynos_drm_plane.c b/drivers/gpu/dr=
m/exynos/exynos_drm_plane.c
> > index 020e8c9cf7de..92ed00e2b6f9 100644
> > --- a/drivers/gpu/drm/exynos/exynos_drm_plane.c
> > +++ b/drivers/gpu/drm/exynos/exynos_drm_plane.c
> > @@ -8,6 +8,7 @@
> >  #include <drm/drm_atomic.h>
> >  #include <drm/drm_atomic_helper.h>
> >  #include <drm/drm_blend.h>
> > +#include <drm/drm_fourcc.h>
> >  #include <drm/drm_framebuffer.h>
> >  #include <drm/drm_print.h>
> >  #include <drm/exynos_drm.h>
> > @@ -161,6 +162,23 @@ static void exynos_drm_plane_destroy_state(struct =
drm_plane *plane,
> >         kfree(old_exynos_state);
> >  }
> >
> > +static bool exynos_plane_format_mod_supported(struct drm_plane *plane,
> > +                                             u32 format, u64 modifier)
> > +{
> > +       unsigned int i;
> > +
> > +       if (modifier =3D=3D DRM_FORMAT_MOD_SAMSUNG_64_32_TILE &&
> > +           format !=3D DRM_FORMAT_NV12)
> > +               return false;
> > +
> > +       for (i =3D 0; i < plane->modifier_count; i++) {
> > +               if (plane->modifiers[i] =3D=3D modifier)
> > +                       return true;
> > +       }
> > +
> > +       return false;
> > +}
> > +
> >  static struct drm_plane_funcs exynos_plane_funcs =3D {
> >         .update_plane   =3D drm_atomic_helper_update_plane,
> >         .disable_plane  =3D drm_atomic_helper_disable_plane,
> > @@ -168,32 +186,9 @@ static struct drm_plane_funcs exynos_plane_funcs =
=3D {
> >         .atomic_create_state =3D exynos_drm_plane_create_state,
> >         .atomic_duplicate_state =3D exynos_drm_plane_duplicate_state,
> >         .atomic_destroy_state =3D exynos_drm_plane_destroy_state,
> > +       .format_mod_supported =3D exynos_plane_format_mod_supported,
> >  };
> >
> > -static int
> > -exynos_drm_plane_check_format(const struct exynos_drm_plane_config *co=
nfig,
> > -                             struct exynos_drm_plane_state *state)
> > -{
> > -       struct drm_framebuffer *fb =3D state->base.fb;
> > -       struct drm_device *dev =3D fb->dev;
> > -
> > -       switch (fb->modifier) {
> > -       case DRM_FORMAT_MOD_SAMSUNG_64_32_TILE:
> > -               if (!(config->capabilities & EXYNOS_DRM_PLANE_CAP_TILE)=
)
> > -                       return -ENOTSUPP;
> > -               break;
> > -
> > -       case DRM_FORMAT_MOD_LINEAR:
> > -               break;
> > -
> > -       default:
> > -               DRM_DEV_ERROR(dev->dev, "unsupported pixel format modif=
ier");
> > -               return -ENOTSUPP;
> > -       }
> > -
> > -       return 0;
> > -}
> > -
> >  static int
> >  exynos_drm_plane_check_size(const struct exynos_drm_plane_config *conf=
ig,
> >                             struct exynos_drm_plane_state *state)
> > @@ -241,10 +236,6 @@ static int exynos_plane_atomic_check(struct drm_pl=
ane *plane,
> >         /* translate state into exynos_state */
> >         exynos_plane_mode_set(exynos_state);
> >
> > -       ret =3D exynos_drm_plane_check_format(exynos_plane->config, exy=
nos_state);
> > -       if (ret)
> > -               return ret;
> > -
> >         ret =3D exynos_drm_plane_check_size(exynos_plane->config, exyno=
s_state);
> >         return ret;
> >  }
> > @@ -308,7 +299,7 @@ int exynos_plane_init(struct drm_device *dev,
> >                                        &exynos_plane_funcs,
> >                                        config->pixel_formats,
> >                                        config->num_pixel_formats,
> > -                                      NULL, config->type, NULL);
> > +                                      config->modifiers, config->type,=
 NULL);
> >         if (err) {
> >                 DRM_DEV_ERROR(dev->dev, "failed to initialize plane\n")=
;
> >                 return err;
> > diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/ex=
ynos/exynos_mixer.c
> > index 9b210ff7449f..5da871e5ac9c 100644
> > --- a/drivers/gpu/drm/exynos/exynos_mixer.c
> > +++ b/drivers/gpu/drm/exynos/exynos_mixer.c
> > @@ -93,6 +93,12 @@ static const uint32_t vp_formats[] =3D {
> >         DRM_FORMAT_NV21,
> >  };
> >
> > +static const uint64_t vp_modifiers[] =3D {
> > +       DRM_FORMAT_MOD_LINEAR,
> > +       DRM_FORMAT_MOD_SAMSUNG_64_32_TILE,
> > +       DRM_FORMAT_MOD_INVALID
> > +};
> > +
> >  struct mixer_context {
> >         struct platform_device *pdev;
> >         struct device           *dev;
> > @@ -148,8 +154,8 @@ static const struct exynos_drm_plane_config plane_c=
onfigs[MIXER_WIN_NR] =3D {
> >                 .num_pixel_formats =3D ARRAY_SIZE(vp_formats),
> >                 .capabilities =3D EXYNOS_DRM_PLANE_CAP_SCALE |
> >                                 EXYNOS_DRM_PLANE_CAP_ZPOS |
> > -                               EXYNOS_DRM_PLANE_CAP_TILE |
> >                                 EXYNOS_DRM_PLANE_CAP_WIN_BLEND,
> > +               .modifiers =3D vp_modifiers,
> >         },
> >  };
> >
> > --
> > 2.56.1.831.g720f3f5937-goog
> >
>
