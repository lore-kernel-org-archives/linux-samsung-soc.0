Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180468;
	b=zX4zzdzxEoTH6dxnmNROoV27567PtjA33w8E/vabo+xuBt7Y/6jV6kGlssSDOXsJzpUr
	 zPGgGWMc1fK2+CWTO7mL7hqjjOzNgieQON0lryP733/hqFALAM/qCJU8YR8ZMumaXRqwZ
	 gKBT5AzycztySvhzlRb1z7RPPJ41aVfAIoHHUGHT6ktawZnKI3zEQW9jXpJ36/rDqqyTO
	 gKdPM6taj9LJsVZ6L5aAYvcCUMf+FBOqDHseQFVctH5QrWLSoNjs5RF3KtmVZvgfM9F+A
	 8mASfMGB8mq7JpostBwZXU36zXvKVPouiUPQo9ax2rMizT6NGaem2gJZoKCagYsyqWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TzSV7LNaPQ0p9DaXZMTXkYGWecfyfye0kB700RgTeLo=;
	b=KuR1yG02dySWTJG/jp76bOfYIsyoebYP0sIj1f9Yv6eYRVFVPYq4SZeIe2oyHO9Zsulr
	 dU3wHxKu0nGezLqwUMi0yaltUON04XyWHrElevSsvf8lksQcv2xhvgQHVgZUvaplliuho
	 jbgUbv+hdYqcBCAbNqL+ibadQzaw8meFqMn0mWwEoXczuxfSWTkDUkakvMakvQjCnh5KB
	 vItqWx8ujGw8jnwHDymqS3kBP2fYJxrRUvoplV9IBTNaCkyRt0xgW7Z1z8NoB3oQI0fXK
	 bLpF3WUeSuMj1a/yumDpfH7RvTpwGumd0WvZ1zYEECaA3xCE/4e5RGuZhOc4p1TlwhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Z+tOmYFb;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F6C606A327
	for <linux-samsung-soc@vger.kernel.org>; Wed,  2 Dec 2026 03:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F6C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Z+tOmYFb
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c516a194350so49890866b.3
        for <linux-samsung-soc@vger.kernel.org>; Tue, 01 Dec 2026 19:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796180466; x=1796785266; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TzSV7LNaPQ0p9DaXZMTXkYGWecfyfye0kB700RgTeLo=;
        b=Z+tOmYFblBquuzu5F0AkOVVngPt0KH9387MpdzrfT5AwLFT9Okak5p2+U6SLwobWtW
         PNgNxuYU7FAteknojcXZNA9Y8AblP0VErnnTfnfBcvU4mOBgBNHKFYGXqwJ/B6zoJtFg
         bkuVIVCdX96IwYRwgUzC04cV07P/yrkoPdSH0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180466; x=1796785266;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TzSV7LNaPQ0p9DaXZMTXkYGWecfyfye0kB700RgTeLo=;
        b=oZHmtpynvmgxJQdSVzRzQWQg/USR38FpBvWi+SgOTGtkF9/I9TCjwsecLaQ7pBwTLU
         ormzloLtOuLTzciKspN1qV4jRanDYab3jmedpCrpP4zCXskJwgDp328FxvcDYHLTknIP
         T5ynWro7/3g3wRyx2yydKSNdhUVruKir/Mv2r8fbaPBuCdsVltJYYa5FlcFxkM5O8fjT
         ptXelACJlPM6W0yeyQElA3u6qCwH2U7bVnp1vDHvlBS2GOGzZRbNVzz1Vy70WClypsvL
         +M2JGmXPnxUEdIx+Q/LzFwQ/ag5h886b5FgUaA2yu1RLUyUgUhaLWkLpjaxHIEM2reoI
         a9hw==
X-Forwarded-Encrypted: i=1; AL+hErFPuGnzhifCeGmQ1FM/RSOYQRxFmB/GtIpvtdiuTwKk8DuwSgz9fJ61HoktaXnsEFy2fzF6Oc1pc+IJZ7UW3lVTWQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8vNt/xfRZYrNVz2tEXIqmmmf32esqxdYS5Ib50fOXZbitBLJWE
	1Qqr8RgZSGqlsmSiVgWsPqgB5UA4kobwtrYw9XACvoS7M65ODMHtgPwk55HRZwEdMARZUNcbgfO
	IAkqLvg==
X-Gm-Gg: AZFdTZeOCKZFiP4kFvcI7hrA+gYqtyzVhbQ2w5yL1Ik5negVH1jfhpTUeX4wIr32uqf
	IhwelzLYC2pCnpilX+NAUyYawYbXqBGsR/Bh7mfkwACsYBBwzt3PCmqJAk9tnAJk3zJ0MZwCXhi
	dw2aNBiMmgge8Q7yR5gii723fwCX1FQrmpUEFkgCTN9PemJ4/EoD6/mD1PshhzOI+SPOy/hPk9D
	0KAsxvh3ORoac/6F7KhidGAiso8EiUj+/BiVZrBq0ARmv12va6U+aQxL7kqcd1Jq8FT9qecl4xl
	AkVRL9Jb3aOFIzQEJqp2I0kY5JvF7yoRNPBFWJp2OJKTuwZ2LG2fOFpUfwiR4TRdN7dMxtrPMCk
	zrGoO5mkZXsKLMCX9bE4Fx06NE8yU5zjcVMgTi5qWhqSU0QLs6XVV6aFjH8h0doiyLcFO5dP7bE
	5gy+TQFTh4sw5TAFVMNNmtVMBOidEsPbiGvioTFCYLeNPXSfV0+pRRDVimeBdv6ACE+s1qVxkFc
	qzM4cHeqa+jyK8anNEknZDjUF4wuYum5Gb+paKCsG7lMDewo1zzZ3aRo4y9vGKHmOf8Hz2PSZ3v
	czkY/TJMAZGWz5lsMnEaFSM0H72nY/S3B91s1u3/eijHOEgkhWFrzymM9n6i3icnJsA=
X-Received: by 2002:a17:907:1187:b0:c49:903e:1e19 with SMTP id a640c23a62f3a-c513a8595d0mr2425749566b.26.1796180466274;
        Tue, 01 Dec 2026 19:01:06 -0800 (PST)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com. [209.85.221.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1308729366b.73.2026.12.01.19.01.03
        for <linux-samsung-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 19:01:03 -0800 (PST)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so7409873f8f.3
        for <linux-samsung-soc@vger.kernel.org>; Tue, 01 Dec 2026 19:01:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF8x4tTUsiVjhR2KbSFntSteJarkJtTfw6mnZfP+WjubN2i0Gr/jTkPa07SUOX2jm3fErdU5Jse1me/xAUprXCheA==@vger.kernel.org
X-Received: by 2002:a05:6000:2605:b0:4c1:62a7:175d with SMTP id
 ffacd0b85a97d-4c162a7180cmr24876380f8f.40.1796180462680; Tue, 01 Dec 2026
 19:01:02 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201043357.2064027-1-hungen3108@gmail.com> <20261201043357.2064027-2-hungen3108@gmail.com>
In-Reply-To: <20261201043357.2064027-2-hungen3108@gmail.com>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 1 Dec 2026 19:00:51 -0800
X-Gmail-Original-Message-ID: <CAD=FV=Xyac+ZVznMehg3L0ZsHpMbHGquT-yC6aZM0F2vFPQ+Ew@mail.gmail.com>
X-Gm-Features: Aa3M54qW68ASmvg2uutZu5VL4AG80sZWksh2-PxSjHwK5mr7p1lXXFsIVXpSOhQ
Message-ID: <CAD=FV=Xyac+ZVznMehg3L0ZsHpMbHGquT-yC6aZM0F2vFPQ+Ew@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/panel: samsung-s6e3ha2: Ignore DCS errors in disable()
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
> If s6e3ha2_disable() returns an error from mipi_dsi_dcs_enter_sleep_mode(=
)
> or mipi_dsi_dcs_set_display_off(), drm_panel_disable() skips clearing
> panel->enabled and s6e3ha2_disable() also skips updating
> bl_dev->props.power. unprepare() still powers the panel off, but the next
> drm_panel_enable() sees the panel as already enabled and does nothing,
> leaving the panel dark.
>
> Log any DCS command failure, continue with the remaining disable sequence=
,
> and always return 0 from s6e3ha2_disable().
>
> Fixes: ed29f9426d9b ("drm/panel: Add support for S6E3HA2 panel driver on =
TM2 board")
> Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
> ---
>  drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)

Reviewed-by: Douglas Anderson <dianders@chromium.org>
