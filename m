Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411861;
	b=RBhB37Jl3RmHqzpLZVLeWQR7ZFj/XpA4yTawUqQzGKY1OYDvwufTapLmxqzGa/e105F/
	 0mauNcewBNbHwad3vwf+ZgK7A/BGRAv6HgrXixrD70yk6rAq4Hd0Wrz6Rn4hPZ1IIdyL0
	 YsQGWVJTFG/qbrvTzg7fYgX7jHAK6aBPHsnO0nwNCCM6bm0IhNDIreLE6aRjHH4sBcrhA
	 ScbfxhwOAu5usKhi3kP5KrgXWV+6KGRy3ir1JiZVMMjs5I+l7G5xI8qYI9MBKumK2VuFn
	 w0KdvyQ+5ymX+8gCt434IBGLrTBIhpioCcHtGq0/+DQRxXujds+GbK6QC/DoaAUaHYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hR91UODAx/Wq46Oqvker2+0oOGfN/938YgVkttuCpCs=;
	b=sk3kZyFWaPkd+IZCkFvNiAnOWfnVUnzBpBJihU+ZWPbpkNrlk5zsfvWl+1oP0MIKdVKm
	 TFRgLTrxFXPgZagv/Xqa9syh7Oqbiv/t27HZSa7MvdQKf43O06diZM65wGLy3WQDW36OQ
	 3/TATwMQEjhbTY/7InZHXl1PjUrVXRk1CJVagpl5L1g3ee1KMeD7OmWqKsVX9UivdrsRt
	 TAIqZZp/Wo1grpH6dWqMoD2b9Xfrqns6cpxtDIFXBf+M7KNQ1boDm/WMpjt9/JQgjSUKr
	 R5DeYP8SlKhGVLndGsJWaA9Gmw9+p53SQcAMEPREreb9ROygmJ29IlRbtcEVCqCi+fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQnrs2AS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFDF606A322
	for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 09:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCFDF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQnrs2AS
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c516a574bffso321738966b.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 01:04:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797411859; cv=none;
        d=google.com; s=arc-20260327;
        b=CMD/ELdqxVxha4POZ77k8QD8sAcSMqTuYvYu7qHsviiEsJ0BPwczkpKWT14FgVm98s
         zSHSQkjSva6jt1C/u1LPIHvjZ/dxpSflO0VhmVMOmmEwEhoSL67HY+WSOqFFdKIS7di1
         Y1QaM+iDn0lp1pDgJR/QFWcUWOIJVHCIKtVyt3LtAaN9Fz43ISzICGL9bJseovLNH8CD
         pqxvp2Rqoy1iakilopsXgZRRsbRJZDWMrT4FwwATQxAvjcba2gjp/FjEaaDpfsY+ygp8
         DTm1M18CFwmVOZthYzySETYgqC+jkpEDaN5/4G4/f8LnAnuyJSATT8Tcvo3kYLmIkhWA
         ZTAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hR91UODAx/Wq46Oqvker2+0oOGfN/938YgVkttuCpCs=;
        fh=n6c4EO68QJhaBtyy3HCzWaN5bIay46YYW4tu8Z4VxD8=;
        b=EuTjhWq/fPyGLKN53c57z9YGkdb+JDwrvttEVyG7ZtLpWjZ4OPjkdMpvBsqZna4ISq
         s5FjJpTMsLiLfV3yScJvzRNT1h1FQSpicJGARJ3hCavYe0CbCkLc+Pqy/HO6YLOuZtMl
         tWAo2ufP7IfaEZjcJl6IRRwbYP/mHC6SbbcfzB9VRkIekvcZ+EKSfeQqZ+LR2eOKy0+N
         YoCyFjn8pCNZP7UUCZc6PdOqwC+2+KcEJydIF6BQHH1ZYnr6a/tjVrIc/2vpg+QQHtuV
         FIer7Q4Cdtdr6nwznKyVabKGDzbMSH78nZZa+SxacHSuIXnw7QrYeifIgJONdf/NFWaX
         u1OA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411859; x=1798016659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hR91UODAx/Wq46Oqvker2+0oOGfN/938YgVkttuCpCs=;
        b=TQnrs2ASdMvZCmTQBINAgFrXzmiA6d348bjUy1IxOwV3c4NsVqn8qblqwEQ7BT5CDU
         SaPGg+OZn9n4a1nFDf7N3xqJMIj2xkodVH6Yma4bJS+enVeXlCFOJV07LtiGMFrcjTMb
         bjnnS0dswZ0Bahk0u6pqHARACgm1+S3ppEw2yldsd2Jpn7XJUPDpwWK+KltdwBXDMQfL
         +uxikFpVLjapW8Tswad2ytRmo4xOTnIl4O3xsq01Km3oTRWENlPNEtAPvBkOsbwysjoa
         L1vMrb5JLu/FAsIhFsr/s6hwOg7fO1N57HYGs7gE07sdpZA3KhPNKM8nGDBcyqHrLQDY
         lsmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411859; x=1798016659;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hR91UODAx/Wq46Oqvker2+0oOGfN/938YgVkttuCpCs=;
        b=AiSMtqFiNT55dD/YstkEma064Az8ZU5SFoyKVYkgGY1Edswqx5eDXT6oGKH04wxgH/
         HUuNwCUMPny799CNoR7sx79Wx+476SqsIhVsaGhaJK5pT0j+rhuIrfze2rjukZcir6cc
         Z9YfO09KHg6hM8/Mz7sZW11EGyqhCxKonYCRFEWdbpr8xyKy9fDO+8tlvFy4lOV7XyHN
         Tr5a7tCvzBaQT3ZWho2e0l6FCh3OwZH59wq4SYKoRGwiJeo73FQwA4TkF6Hl+EadvjBh
         xWDHg+F8gX9hTzVh6XOj8NhhPUIvWq1gPv74gRGaFne88T5MJ4yqy3D/lTFNO9I1Qd8e
         ea7A==
X-Forwarded-Encrypted: i=1; AL+hErH1K080n5gmwSSi30/mDEoMzyteJ3sywaMyqyaMPaqgpO/rNQ3bdFs5Q7WJdeMg5iIEQ4kT8Fynf+U+Yni34vN2UA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG08iUCTO+kMjeiw+1yvCE3hr3QuL/rjnVSDimM4fhSHDcAeKxu
	+cqqxAdJPyQXNXeS3IezC+UkI8SiWbu4NnBCqb3bELL2IIB2aM7i451TEUDkJrirC5bJadNBOzm
	LC0Z0gKUmIZmfW16rqave+3DYYvSjUcE=
X-Gm-Gg: AZFdTZco1fVSYLxzQRHzdoNRImWk77zm1vpitkgGdIXzxgBK5Z0nA/nsPdtBysCNEO6
	samMj6KTo54ZxX77TEKkKCJJl9ji6xQDwsh7E51p2YNF5acPnag2oi2sdu2cY90F5TSSlywdibS
	F2f04RYQa12xY49/GoGFV9Y68qM9PwPzGNPlOZbG9veiqd+9GOKPVGQPfzfbvko4GRbDNWWbPpH
	qtIf88A90dydKCbNenrX8oppFaRyk7Gt3/dxT/UTVWNBjkTyiygS5YCrAorkrFLQUU6UguMQp21
	xWLCSL7FkiZL/JboPp8JtmK7EGKzeXI+/0mQtMNfnv9SCBgugkDAxli0nHcvxpO6QlQEK3psWoD
	lewj+SzOulyGSfT8gPFMdqUc7Nwd93fM0TS94NfW1qbuqzHmc0gFlXdSlZU0JGrXDMVgxQgNCPh
	KAeFRmi2BIQNXY
X-Received: by 2002:a17:906:d554:b0:c55:a2bc:f868 with SMTP id
 a640c23a62f3a-c56751cf158mr106730466b.48.1797411858872; Wed, 16 Dec 2026
 01:04:18 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216084621.861491-1-wenst@chromium.org> <20261216084621.861491-2-wenst@chromium.org>
In-Reply-To: <20261216084621.861491-2-wenst@chromium.org>
From: Inki Dae <daeinki@gmail.com>
Date: Wed, 16 Dec 2026 18:03:40 +0900
X-Gm-Features: Aa3M54o00qqeQ4fB5-VA6OoZ2CwUjPQbXCUJRfD_zwR4ezisUcy927loAdlItQk
Message-ID: <CAAQKjZM5ESUQ_BcxA1dox4i8mYNp=n=ywoMiV6fYiD0=iK2D9w@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] drm/exynos: hdmi: Move mode_valid to encoder and
 replace mode_fixup
To: Chen-Yu Tsai <wenst@chromium.org>
Cc: Seung-Woo Kim <sw0312.kim@samsung.com>, Kyungmin Park <kyungmin.park@samsung.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Andrzej Hajda <andrzej.hajda@intel.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Moving mode_valid to the encoder and dropping the fallback logic
resolves the issues I raised in v1. This looks good to me.
You can ignore my review comment on v1.

Thanks,
Inki Dae

2026=EB=85=84 12=EC=9B=94 16=EC=9D=BC (=EC=88=98) =EC=98=A4=ED=9B=84 5:46, =
Chen-Yu Tsai <wenst@chromium.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> hdmi_mode_fixup() currently scans all connectors looking for one whose
> legacy connector->encoder matches the HDMI encoder, and falls back to
> copying the first valid mode from connector->modes into adjusted_mode
> whenever the requested pixel clock is unsupported.
>
> This causes several issues under atomic modesetting:
> - On an initial enable from a disabled CRTC, legacy connector->encoder
>   is still NULL during atomic check, so hdmi_mode_fixup() skips mode
>   validation on the first modeset.
> - drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
>   ->mode_fixup() even when neither mode_changed nor connectors_changed
>   is set. On a subsequent non-modeset commit that includes the
>   connector, connector->encoder now matches and hdmi_mode_fixup() can
>   silently replace crtc_state->adjusted_mode without triggering a
>   modeset, leaving hardware state (such as Mixer's MXR_BIT_INTERLACE)
>   out of sync with adjusted_mode and skipping
>   drm_atomic_add_affected_planes().
> - Even on a real modeset, substituting a fallback mode into
>   adjusted_mode leaves the HDMI PHY and timing generator programmed for
>   the unadjusted crtc->state->mode (failing the PHY configuration
>   lookup) while Mixer uses the fallback adjusted_mode, and traverses
>   connector->modes without holding dev->mode_config.mutex.
>
> Move hdmi_mode_valid() from hdmi_connector_helper_funcs to
> exynos_hdmi_encoder_helper_funcs so both mode probing (via
> drm_mode_validate_pipeline()) and atomic modesets (via
> drm_atomic_helper_check_modeset()) validate the HDMI PHY pixel clock and
> reject unsupported modes cleanly. Replace hdmi_mode_fixup() with a
> minimal hdmi_atomic_check() that drops the broken fallback loop and only
> calls drm_mode_set_crtcinfo() when mode_changed or connectors_changed is
> set.
>
> This bug was identified and the fix and commit message were drafted with
> an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested for
> arm64 with LLVM=3D1 W=3D1; not runtime-tested on Exynos hardware.
>
> Fixes: 47a7deff3606 ("drm/exynos: atomic phase 3: use atomic .set_config =
helper")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
>  drivers/gpu/drm/exynos/exynos_hdmi.c | 65 +++++-----------------------
>  1 file changed, 11 insertions(+), 54 deletions(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exyno=
s/exynos_hdmi.c
> index ad36446c6bbb..149dcd9492df 100644
> --- a/drivers/gpu/drm/exynos/exynos_hdmi.c
> +++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
> @@ -930,10 +930,10 @@ static int hdmi_find_phy_conf(struct hdmi_context *=
hdata, u32 pixel_clock)
>         return -EINVAL;
>  }
>
> -static enum drm_mode_status hdmi_mode_valid(struct drm_connector *connec=
tor,
> +static enum drm_mode_status hdmi_mode_valid(struct drm_encoder *encoder,
>                                             const struct drm_display_mode=
 *mode)
>  {
> -       struct hdmi_context *hdata =3D connector_to_hdmi(connector);
> +       struct hdmi_context *hdata =3D encoder_to_hdmi(encoder);
>         int ret;
>
>         DRM_DEV_DEBUG_KMS(hdata->dev,
> @@ -952,7 +952,6 @@ static enum drm_mode_status hdmi_mode_valid(struct dr=
m_connector *connector,
>
>  static const struct drm_connector_helper_funcs hdmi_connector_helper_fun=
cs =3D {
>         .get_modes =3D hdmi_get_modes,
> -       .mode_valid =3D hdmi_mode_valid,
>  };
>
>  static int hdmi_create_connector(struct drm_encoder *encoder)
> @@ -993,59 +992,16 @@ static int hdmi_create_connector(struct drm_encoder=
 *encoder)
>         return ret;
>  }
>
> -static bool hdmi_mode_fixup(struct drm_encoder *encoder,
> -                           const struct drm_display_mode *mode,
> -                           struct drm_display_mode *adjusted_mode)
> +static int hdmi_atomic_check(struct drm_encoder *encoder,
> +                            struct drm_crtc_state *crtc_state,
> +                            struct drm_connector_state *conn_state)
>  {
> -       struct drm_device *dev =3D encoder->dev;
> -       struct drm_connector *connector;
> -       struct drm_display_mode *m;
> -       struct drm_connector_list_iter conn_iter;
> -       int mode_ok;
> -
> -       drm_mode_set_crtcinfo(adjusted_mode, 0);
> -
> -       drm_connector_list_iter_begin(dev, &conn_iter);
> -       drm_for_each_connector_iter(connector, &conn_iter) {
> -               if (connector->encoder =3D=3D encoder)
> -                       break;
> -       }
> -       if (connector)
> -               drm_connector_get(connector);
> -       drm_connector_list_iter_end(&conn_iter);
> -
> -       if (!connector)
> -               return true;
> -
> -       mode_ok =3D hdmi_mode_valid(connector, adjusted_mode);
> -
> -       if (mode_ok =3D=3D MODE_OK)
> -               goto cleanup;
> -
> -       /*
> -        * Find the most suitable mode and copy it to adjusted_mode.
> -        */
> -       list_for_each_entry(m, &connector->modes, head) {
> -               mode_ok =3D hdmi_mode_valid(connector, m);
> -
> -               if (mode_ok =3D=3D MODE_OK) {
> -                       DRM_INFO("desired mode doesn't exist so\n");
> -                       DRM_INFO("use the most suitable mode among modes.=
\n");
> -
> -                       DRM_DEV_DEBUG_KMS(dev->dev,
> -                                         "Adjusted Mode: [%d]x[%d] [%d]H=
z\n",
> -                                         m->hdisplay, m->vdisplay,
> -                                         drm_mode_vrefresh(m));
> -
> -                       drm_mode_copy(adjusted_mode, m);
> -                       break;
> -               }
> -       }
> +       if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
> +               return 0;
>
> -cleanup:
> -       drm_connector_put(connector);
> +       drm_mode_set_crtcinfo(&crtc_state->adjusted_mode, 0);
>
> -       return true;
> +       return 0;
>  }
>
>  static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
> @@ -1580,7 +1536,8 @@ static const struct drm_encoder_funcs exynos_hdmi_e=
ncoder_funcs =3D {
>  };
>
>  static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helper_=
funcs =3D {
> -       .mode_fixup     =3D hdmi_mode_fixup,
> +       .mode_valid     =3D hdmi_mode_valid,
> +       .atomic_check   =3D hdmi_atomic_check,
>         .enable         =3D hdmi_enable,
>         .disable        =3D hdmi_disable,
>  };
> --
> 2.56.1.987.g2ec0ab4260-goog
>
>
