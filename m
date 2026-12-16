Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797412071;
	b=NtFEy332p/WbTb6MUtes8+6cGoiTK4DHrzTZT/A6FJnQyaoOQZIZ4ZdOgT9HaGOC9I2Q
	 jp5GJ2i4y8j58kMuAioqPGQbnPNkHUwgb1K5hnrwUz6SsQK4XMxDmX0sIsDo0Cvj8frUH
	 suAp2gF3ZU10FzPxzAzuPGg2fV51Z+lzut4whlgbqX5Z0ZLdq7PJOqv4ZLSfwvJc9ygAs
	 6DcrXBJnCkqqhL2RUz6ftNtP9VqNpPh6Cy/9CEFBuAZMV7KtoIo1HquNahfaKkTvQPFQb
	 /eV+2PXBMCyO0QlMsxUGhTxMWl/1SXH/av3N9YcWIC4RBXrzCiG1qjBU63pDthaUBJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0q8l+HCXjxy2RnUHQF5qmaRxe04MLXeNSY6u8rU/e0Y=;
	b=NRYkj6CfR/EJRzIOPmxfapia4NpL8noQdu32XP390har7NMuFgotYMrDXkkxOUX009xT
	 w6Tefei1Jnz9Fb000MRDeJugVm85gN0qfgK/AbqoWx62zclgYcH2DYs1XEC2lQma5p35p
	 u1f3BpmXlO2AsUhq+vWqqDyAmCSbqZPyGUvtj9xHIF8SuhrIwzgjR3blORtr7rfSLB46y
	 ZC5/cqCHYM7ISMZKTIz7l2lNB8FUYUEUyNDx0ISi7Ou2BqtywRfy6cy0rxpSu27q3cLL6
	 BhEXMi9h5GoPiCcf1nJnA/BkYAg7ZyM8vS3A/Jfd3p6XTsI+DwUUjtp4Y+OlGVF14MA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="TnadyX/Z";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82499606A321
	for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 09:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82499606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=TnadyX/Z
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67990a45e02so1807723d50.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 01:07:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797412069; cv=none;
        d=google.com; s=arc-20260327;
        b=rU4CBjGLNOeOz/QDPF6p3VAuHpVqjxy7//EahoJL65Z7dGfZlFDiKauCrUWI9ThnKq
         T5bSN9C/hLIG1pLZ7nBytVmqrMEZ/k9hJYtprWKDcRY+N40FWsV1A89zpOjwSxdQdDVR
         woXvoZBHBqK6/6SYN0JPz1hKeqeHeChK4GZ9kjHucJI1k2z4qaTiMPf81+T4Eqg62VQf
         77ywcHBgssReOs3BAlpRjnrNQ4M5+0uLHN/6igBanXnUZNlWUDi/eL9z8awVN188LmDf
         Y7KBXTozcT+vwywHmABo9t1oyDC7sAn2oWcEs5COfT6OqVFso77y0YEcBt+KfX4wpeUA
         ho4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0q8l+HCXjxy2RnUHQF5qmaRxe04MLXeNSY6u8rU/e0Y=;
        fh=CGqVqWWsfrwg3PYUl5dQeK6GZ5+OhpR05ZStI1EaPMU=;
        b=JJgcYgBl7hqzQyV7SNPXvxD0Om2KXBAcvIgY3K52+9mvppaqmxJtmfYpyw55OhlDuZ
         VeVEXT6nZnFa/0cE3jy5mkExYlYu5LT3ECFDVVqfEcyfa8V8Br5Y2iEqp1X/DYQgYUqQ
         ulS404F4EEmVnFQwHPkqzCgy4M0WTv2UoHSPaY6ov7vnKYJFIGILVMYEGJl2a7IUbEUM
         OfCez15OsB11TQ1RbrfL4crZUIVLCCbZF6gK495B9DhxC4Rc3+k3tQycxaavwe2iPO/i
         y4MVEsPYq48fwhlg6T5wyX5YGMqg2DZVhFiSH62RFxgpL5do5lPbT7ZfTuccBGvXhIcd
         Mldg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797412069; x=1798016869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0q8l+HCXjxy2RnUHQF5qmaRxe04MLXeNSY6u8rU/e0Y=;
        b=TnadyX/ZATmSPVNGdJkMZTR9/sfRdMp9E4O48xb7iiYQIVNL8b13I7hN+KDLjnBYCe
         2DURD5jM9g519lafAHakkRGHqdY9fUXst5FP6LO1BaZdsJyhv5z1DFjLQv4Ayk1yGrL3
         U3oRX9h64nzHn1hSFI8jYt/38y5DuGkUZYUZg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412069; x=1798016869;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0q8l+HCXjxy2RnUHQF5qmaRxe04MLXeNSY6u8rU/e0Y=;
        b=HjL011oygxI9qA5BOst08vzazAEW1q2955tbxXcGtx7dxr5ybvY1ZhixZU5uN0CmOo
         uEhEt4RZ7TpEqI+7dSGuFE9ayo6/W8ElJmDiw0/CZEwF3uuMo6EWPpRekkQ961/AZBSN
         dc6BW26lopryu3u1JDtW3hv5f+hyWVSYHhs/uJgQJdRFVhBPIpvmwjBRSRtWawCO1kId
         mDR5jQ5iDaDk+4H0CaxuO61WLIhHmJxNDkO0d/4cuuJ8sauQf0XQKyU2KrxpgzhjN/Y8
         BcUpIwWDNzXJxqqfwn8qiEQRDulbo05SkVFKJ4SsKnNFH03dSgXybm8EeLiuU8XzJ1zP
         EhAg==
X-Forwarded-Encrypted: i=1; AL+hErE87BhXzCphDZZo4pmtFQZtgzZ5JHA7GnWE1ikc9WrWuPfuF/kp8uYai9bzn34VGNPUaCDL7ORUgAiq497r6ibQvg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRHnMob3q21L/e7xnp8xfYbq0yDplu1scGy3eZo4AKV7ISNE/1
	F5pGRDym+2KEnjEipxKilWcepZ56ldi6X8ZzU5Lgnzz90yJaU07uW6olkSUjdzgYqokTwHXCkpW
	AJEFm0Hq59YKKQ6u2/wa8Sl4yyJVO9GJD0hyha1QgJHGV1sqP6y0RPfqU
X-Gm-Gg: AZFdTZcoDDR2zH+OhXI+NxEJZsPnG01Y/yt0YALhmpQZK+vGPEAQ8BSKuCCxaq51tsm
	Qo0Zh3nESHstFUuCOSQuzTMUXLQMbDlmwM444OTRPbk8nG0vhwnQbtXK3s9w5eZ4UkXcx1qVxtK
	5z+Xq0P39zRQyTwgxEcjNHDzGOfQ4gBAqC2e9JY0JPy5/Ynx9N2t+owY4OQeU2Yfr+4vdw6CstI
	na15AxwcBrXQrxveNIViZfKOSpSNv9u5yk8QNFVP76sVMXpBeMcjB+C9rxckizur0hmpy4eBSWF
	Na/B/ZwtWq5JJA8cKHNI7/ZeZl6j/T3r6nwzJRFGlYAHzT3geMxOgCg5MDfxTuOnpaXGJcPLlt+
	8K7S8e68mWOa1lmZim4X8OiEtBKqlTaSZK818FlAYIRZ1e6qpkzD3CvLzHITVOYmLiDBD3W0UZK
	ThD2fpl6g2gqEY
X-Received: by 2002:a05:690e:4193:b0:67d:c29e:944e with SMTP id
 956f58d0204a3-680a445da40mr591527d50.48.1797412069508; Wed, 16 Dec 2026
 01:07:49 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215072415.2975393-1-wenst@chromium.org> <20261215072415.2975393-2-wenst@chromium.org>
 <CAAQKjZOwYXDZBnDju9D_kdqJEdaFfH5ARbfTuPOtL5MWvx-bSg@mail.gmail.com>
In-Reply-To: <CAAQKjZOwYXDZBnDju9D_kdqJEdaFfH5ARbfTuPOtL5MWvx-bSg@mail.gmail.com>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Wed, 16 Dec 2026 17:07:37 +0800
X-Gm-Features: Aa3M54q0eIKBDOvUiU3Da--5W26GtUy7paIfuPiaUthegwYcBFZs8qWDulUsXe4
Message-ID: <CAGXv+5EfD8Cyze3Pzqx36NtgSHyf_3=FooCSVFhDYYg-89Ti4A@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/exynos: hdmi: Convert hdmi_mode_fixup() to atomic_check
To: Inki Dae <daeinki@gmail.com>
Cc: Seung-Woo Kim <sw0312.kim@samsung.com>, Kyungmin Park <kyungmin.park@samsung.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Andrzej Hajda <andrzej.hajda@intel.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 4:50=E2=80=AFPM Inki Dae <daeinki@gmail.com> wrote:
>
> Hi Chen-Yu Tsai,
>
> 2026=EB=85=84 12=EC=9B=94 15=EC=9D=BC (=ED=99=94) =EC=98=A4=ED=9B=84 4:24=
, Chen-Yu Tsai <wenst@chromium.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
> >
> > hdmi_mode_fixup() currently scans all connectors looking for one whose
> > legacy connector->encoder matches the HDMI encoder, and runs on every
> > atomic commit that includes the connector.
> >
> > This causes two issues under atomic modesetting:
> > - On an initial enable from a disabled CRTC, legacy connector->encoder
> >   is still NULL during atomic check, so hdmi_mode_fixup() skips mode
> >   adjustment on the first modeset.
> > - drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
> >   ->mode_fixup() even when neither mode_changed nor connectors_changed
> >   is set. On a subsequent non-modeset commit that includes the
> >   connector, connector->encoder now matches and hdmi_mode_fixup() can
> >   silently replace crtc_state->adjusted_mode with a fallback mode from
> >   connector->modes without triggering a modeset, leaving hardware state
> >   (such as Mixer's MXR_BIT_INTERLACE) out of sync with adjusted_mode an=
d
> >   skipping drm_atomic_add_affected_planes().
> >
> > Convert hdmi_mode_fixup() to .atomic_check(), use &hdata->connector
> > directly instead of scanning legacy connector->encoder pointers, and
> > return early when neither mode_changed nor connectors_changed is set so
> > adjusted_mode is only modified during actual modesets. Also call
> > drm_mode_set_crtcinfo() after copying a fallback mode into
> > adjusted_mode.
> >
> > This bug was identified and the fix and commit message were drafted wit=
h
> > an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested fo=
r
> > arm64 with LLVM=3D1 W=3D1; not runtime-tested on Exynos hardware.
> >
> > Fixes: 47a7deff3606 ("drm/exynos: atomic phase 3: use atomic .set_confi=
g helper")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> > ---
> >  drivers/gpu/drm/exynos/exynos_hdmi.c | 40 ++++++++++------------------
> >  1 file changed, 14 insertions(+), 26 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exy=
nos/exynos_hdmi.c
> > index ad36446c6bbb..a961bf3718e3 100644
> > --- a/drivers/gpu/drm/exynos/exynos_hdmi.c
> > +++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
> > @@ -993,34 +993,24 @@ static int hdmi_create_connector(struct drm_encod=
er *encoder)
> >         return ret;
> >  }
> >
> > -static bool hdmi_mode_fixup(struct drm_encoder *encoder,
> > -                           const struct drm_display_mode *mode,
> > -                           struct drm_display_mode *adjusted_mode)
> > +static int hdmi_atomic_check(struct drm_encoder *encoder,
> > +                            struct drm_crtc_state *crtc_state,
> > +                            struct drm_connector_state *conn_state)
> >  {
> > -       struct drm_device *dev =3D encoder->dev;
> > -       struct drm_connector *connector;
> > +       struct hdmi_context *hdata =3D encoder_to_hdmi(encoder);
> > +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjuste=
d_mode;
> > +       struct drm_connector *connector =3D &hdata->connector;
>
> Using the HDMI connector directly fixes the first enable, when the
> legacy connector->encoder pointer may still be NULL.
>
> >         struct drm_display_mode *m;
> > -       struct drm_connector_list_iter conn_iter;
> >         int mode_ok;
> >
> > -       drm_mode_set_crtcinfo(adjusted_mode, 0);
> > -
> > -       drm_connector_list_iter_begin(dev, &conn_iter);
> > -       drm_for_each_connector_iter(connector, &conn_iter) {
> > -               if (connector->encoder =3D=3D encoder)
> > -                       break;
> > -       }
> > -       if (connector)
> > -               drm_connector_get(connector);
> > -       drm_connector_list_iter_end(&conn_iter);
> > +       if (!crtc_state->mode_changed && !crtc_state->connectors_change=
d)
> > +               return 0;
>
> This early return preserves adjusted_mode on commits that leave the
> mode and connector configuration unchanged.
>
> >
> > -       if (!connector)
> > -               return true;
> > +       drm_mode_set_crtcinfo(adjusted_mode, 0);
> >
> >         mode_ok =3D hdmi_mode_valid(connector, adjusted_mode);
> > -
> >         if (mode_ok =3D=3D MODE_OK)
> > -               goto cleanup;
> > +               return 0;
> >
> >         /*
> >          * Find the most suitable mode and copy it to adjusted_mode.
>
> The fallback below walks connector->modes. That list is protected by
> mode_config.mutex, which the encoder atomic check need not hold.
> Connector probing can sort the list after dropping the connection
> lock. If we keep the fallback, how do we protect this walk against
> reprobe?
>
> > @@ -1032,20 +1022,18 @@ static bool hdmi_mode_fixup(struct drm_encoder =
*encoder,
> >                         DRM_INFO("desired mode doesn't exist so\n");
> >                         DRM_INFO("use the most suitable mode among mode=
s.\n");
> >
> > -                       DRM_DEV_DEBUG_KMS(dev->dev,
> > +                       DRM_DEV_DEBUG_KMS(hdata->dev,
> >                                           "Adjusted Mode: [%d]x[%d] [%d=
]Hz\n",
> >                                           m->hdisplay, m->vdisplay,
> >                                           drm_mode_vrefresh(m));
> >
> >                         drm_mode_copy(adjusted_mode, m);
> > +                       drm_mode_set_crtcinfo(adjusted_mode, 0);
>
> This updates adjusted_mode, but hdmiphy_conf_apply() still looks up
> state->mode.clock. The check can therefore pass with a fallback mode
> and fail to find a PHY configuration at enable time. Could v2 validate
> the clock the PHY will use and return -EINVAL if it is unsupported?
>
> That would also let us drop the fallback walk. If we keep it, the PHY
> and HDMI timings both need to use the selected mode.

Indeed this is what v2 (sent a few minutes before your reply) does.
The list is no longer walked, and invalid clocks are rejected in
hdmi_mode_valid(), which is now an encoder callback.

v2: https://lore.kernel.org/all/20261216084621.861491-1-wenst@chromium.org/


> >                         break;
> >                 }
> >         }
> >
> > -cleanup:
> > -       drm_connector_put(connector);
> > -
> > -       return true;
> > +       return 0;
>
> If the fallback stays, please return an error when the loop finds no
> usable mode. This return currently reports success in that case too.
>
> >  }
> >
> >  static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
> > @@ -1580,7 +1568,7 @@ static const struct drm_encoder_funcs exynos_hdmi=
_encoder_funcs =3D {
> >  };
> >
> >  static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helpe=
r_funcs =3D {
> > -       .mode_fixup     =3D hdmi_mode_fixup,
> > +       .atomic_check   =3D hdmi_atomic_check,
> >         .enable         =3D hdmi_enable,
> >         .disable        =3D hdmi_disable,
> >  };
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >
> >
