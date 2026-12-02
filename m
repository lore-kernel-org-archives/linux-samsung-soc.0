Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180474;
	b=SGChMQH6yC8EhGUt8vwCosuTD6/lnav48AX2eRA18HSv9LZCsu1+2YiS4joIPmI+ndEr
	 Bctz9H+rlys6xqlxzwCrO3VopQnoM7XTxYiTbBHjJEfkPVarbZMd2f+exXekjhgyccPZd
	 qQR5eZp2E57/6wP9r7xKoaZo5+N269tELdBU/QY+TAlnI98yRbmmF1mXrQ5jCsnjd27TU
	 yAklk15zTyHmR1ficHqS8Q5MtdyhAHhMX3hiLpDJEzfKhl0Uqu+mPvFW8p2OVRi/uX0nM
	 vvU6UFcd3kZesAgaz69ln+t2Y5jFx0akfm2htFjeIEmQlPGzmZMIT6WYLEhLVBppl8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7wbDhYLNpraz4db873+KKFVE6i2DKlTf2ipKHZM/yNw=;
	b=aNZKoazWGaZr8pEAMHTVhN1BNSgOuFkVhdzbp7/S+MOSwiNrL8W3fr10q1Y/2b8h2pO8
	 357nFHqYvcjaepuSD+EK6XNCeTWRDlT2BvogRRiw6w0P+Es51KNid0rvnrRyUSM8S38cF
	 7krbIAJWtETJhEpZ2CqA37iIk4axF/WL0MRRH1Q/MOEH0uDKteRf9ZRNCkv5LhX452cUm
	 5fR+7ME2GQxrEx8rL0af/6GFZVbCApZStRZfmw9pQIdQhTOAuJMv5hyMHjllTgOmcuOB0
	 yh5QQZZYKCmZ4BeuLP+6x32f7bSJ9XWo5iGEp/Q+vVUIzcjheJdGNVyc4aEu7eX6aoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=lS4utFO4;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB14606A31A
	for <linux-samsung-soc@vger.kernel.org>; Wed,  2 Dec 2026 03:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=lS4utFO4
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso8639020a12.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 01 Dec 2026 19:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796180473; x=1796785273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7wbDhYLNpraz4db873+KKFVE6i2DKlTf2ipKHZM/yNw=;
        b=lS4utFO4NXUvPOiQqQynj90IxrtmO1luGSi5s8X0vJgzvdmVBvFhJFS+KXKbO0CDaS
         n0W4a2htQm/Qe5uh4ekKkFGR8upKCyIbreqP+01Z0qapG+45CnWzN1qWfNNOEDp8Tay4
         +fTyO7nhXwur0KCI8Yg5bpD6qIbjV+5fwe2eE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180473; x=1796785273;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wbDhYLNpraz4db873+KKFVE6i2DKlTf2ipKHZM/yNw=;
        b=0uORT4ao7DEK+7CquBfme1qEun/iwAWPYaLre8JUxQUKNsq0Uc/fcOcG4XieDG+sjO
         nncpl1atLiuSCS6djsXQ16HnEQCT9q32YyUIDwJCM2R5x02MxVymnl7JTX9RgsNS0luu
         bfEYzppKmH5lk3RfCMcZ2wJMZ4CBX+WIdNPDYkPZpq/tM3IiYtKwosytVqu7Y6L5ZKf/
         dkjyjBOR6JqsZlKxJyRssrBC8SA/j1EC4uVhHhOpiMyZTHlldWkHVTczk74+Qpc1MSXM
         Uuko9fER16hJ1MRUyhyTPAhYEztYagZ3AlgAr8bWlbg7qoa2kSTU8FIRoNdo5fza1Dwx
         PrEw==
X-Forwarded-Encrypted: i=1; AL+hErHW/ewQmMmsYxsWZG+3DEVJGmhQbtKlLfEOwyQW0SpSppO4GhyF2zCF0SAa9DgibomIQybQraA1KlSpDncGcfAy4Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/wn+5lgz1C9SMUmgpY2Bn/eeCW8o7uJ61EzM8EpvxGuJRm6lRt
	ioMXfU3D8cheYLWfLZizljjNitAt02GLsM2SRYY02wSzndLBZkbpIiOJOWb+xM2oypktEoKeT4+
	WCJwMYw==
X-Gm-Gg: AZFdTZfkWZ67Cb9nk9igA0lIaHCZnWx4IU+tt3GDEXn/04sVbYCi7Efsm6D2fj+5rOu
	tki4W3k8eCcfQMqcCbD2YaAc3PcofK1GzP6ErGdwhmYeFz+fM4QfiuBMnlvsmFwWZU2dJS19Vho
	nmJ9t/5dnYoU+75EYX/6qgRKms7TVLLTQIlo75RvmRBwcydzp4E9FOSDC/Pcn6+d/SBJdIy+XVB
	4wQciG2cIS098sCS/SgsAf2dtNEE7TB7lRiqjFWldGC22f1ZugMOxf6DwkLuLhrovsO/+nMRP8c
	vzxc/LgRoEmj2rTVpTD6tfyCRn+6dvNibeLkWrFvxT2bOS3rxJCRxK3sbExGtIvnquoETGhZLLF
	HqfIwXjJy2L1weO5YAPMKz7otfMKYEqMdcFv5vKC01uL1qNFNnuov27KxSYFNwMXPb40bQ8fYab
	xNh6qH1Dn9MkIVnJ5nA6dSV5yv79YIhfyDcReuaWCjS90y98asnIlTNfvMgprC46wNyqkIHoYh4
	3JDprls6eCXLer02HyEtz2BrK2UUQZMokRtTOCvWUoNJpxmD+fVhq1DgsBy4pkgY3tnnb5N+lD4
	3hNRWMsXjeO4nGa/L6UpkEDdAtYxKk2wXFXgm+UAfl7ron6VxW/bT39T6r/ggDBvXBU=
X-Received: by 2002:aa7:df08:0:b0:6b7:1c:eae6 with SMTP id 4fb4d7f45d1cf-6ba37d63d91mr20613354a12.10.1796180472882;
        Tue, 01 Dec 2026 19:01:12 -0800 (PST)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com. [209.85.128.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc604de8a7sm344313a12.17.2026.12.01.19.01.11
        for <linux-samsung-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 19:01:12 -0800 (PST)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so103209085e9.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 01 Dec 2026 19:01:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF5S/h41ytBzm+G2cfTPNsWFp4tDbK4TnxrxgwDqHM87nmQYQ9TgQVaswswfZrhq2oVyPFbnnDzdlAetcZ9npZfug==@vger.kernel.org
X-Received: by 2002:a05:600c:3b8a:b0:4bb:76d9:f81a with SMTP id
 5b1f17b1804b1-4bb88824fc8mr801091535e9.34.1796180470841; Tue, 01 Dec 2026
 19:01:10 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201043357.2064027-1-hungen3108@gmail.com> <20261201043357.2064027-3-hungen3108@gmail.com>
In-Reply-To: <20261201043357.2064027-3-hungen3108@gmail.com>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 1 Dec 2026 19:00:59 -0800
X-Gmail-Original-Message-ID: <CAD=FV=XM04NJa=W1r8j_Uz0MSKWDoF-tHckiPsq9c73K7A7V3g@mail.gmail.com>
X-Gm-Features: Aa3M54pPHc2pkwL4xoecx3zI3zGwZUcFV0RNftK9qwSiXCwOCtC7AYZY5HzrWk4
Message-ID: <CAD=FV=XM04NJa=W1r8j_Uz0MSKWDoF-tHckiPsq9c73K7A7V3g@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/panel: samsung-s6e3ha2: Use mipi_dsi_*_multi() functions
To: Hsieh Hung-En <hungen3108@gmail.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, 
	airlied@gmail.com, simona@ffwll.ch, hoegeun.kwon@samsung.com, 
	human.hwang@samsung.com, dh09.lee@samsung.com, treding@nvidia.com, 
	andrzej.hajda@intel.com, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Mon, Nov 30, 2026 at 8:34=E2=80=AFPM Hsieh Hung-En <hungen3108@gmail.com=
> wrote:
>
> Replace the deprecated MIPI DSI DCS helpers and the custom
> s6e3ha2_dcs_write(), s6e3ha2_dcs_write_seq_static(), and
> s6e3ha2_call_write_func() wrappers with the mipi_dsi_*_multi() helpers,
> as suggested in Documentation/gpu/todo.rst.
>
> Convert the static command helpers to void functions taking a
> struct mipi_dsi_multi_context pointer, keeping their original names and
> command sequences intact. Use mipi_dsi_usleep_range() in
> s6e3ha2_panel_init(), while keeping plain msleep(40) in
> s6e3ha2_disable() and clearing accum_err between commands so
> SET_DISPLAY_OFF is still attempted if ENTER_SLEEP_MODE fails.
>
> Split the DSI brightness write sequence out of s6e3ha2_set_brightness()
> into s6e3ha2_apply_brightness() so that s6e3ha2_enable() can share its
> own mipi_dsi_multi_context. This skips brightness writes if any earlier
> command in s6e3ha2_enable() failed and propagates the first error. The
> range and bl_dev->props.power checks remain in s6e3ha2_set_brightness()
> for backlight core callers; when called from s6e3ha2_enable(),
> brightness is already bounded by backlight core and props.power is set
> to BACKLIGHT_POWER_REDUCED in prepare() and disable(), so behavior is
> unchanged. Removing bl_dev from s6e3ha2_update_gamma() also drops the
> redundant self-assignment of bl_dev->props.brightness.
>
> The _multi() helpers now log failed DCS transfers automatically;
> s6e3ha2_panel_init(), s6e3ha2_enable(), and s6e3ha2_set_brightness()
> previously did not log errors, and s6e3ha2_disable() no longer needs
> manual dev_err() calls.
>
> Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
> ---
>
> Notes:
>     - Mechanically extracted all 29 static DCS command byte sequences
>       from s6e3ha2_dcs_write_seq_static() before and
>       mipi_dsi_dcs_write_seq_multi() after, verifying that every
>       sequence and byte value matches identically.
>     - Mechanically verified the call order in s6e3ha2_panel_init(),
>       s6e3ha2_disable(), and s6e3ha2_enable(), and that
>       s6e3ha2_apply_brightness() issues the exact same command
>       sequence previously in s6e3ha2_set_brightness().
>     - For the two non-static writes, s6e3ha2_update_gamma() and
>       s6e3ha2_set_vint() keep the same payload computation and only
>       switch to mipi_dsi_dcs_write_buffer_multi() and
>       mipi_dsi_dcs_write_var_seq_multi().
>
>  drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c | 289 ++++++++----------
>  1 file changed, 123 insertions(+), 166 deletions(-)

Reviewed-by: Douglas Anderson <dianders@chromium.org>
