Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758207;
	b=tImW4QaokBtcQo1xGINEQGpJoahyTkPYHt8FvSK8pnstiW7WRuVrwoixvnYPY4HMH3PS
	 zDu8czy/G5LH0HdJwM0XOdWyi8S+8498caZX82Ps00NL16zbv75dOqTxEFKb8uEpZYc10
	 FK7pA16npPQXZtVhDPznOm1NSxF7QiIQREzo8vEUJYg+PsbB8yQBUnEE2BoOFhi0mDCtf
	 xJW/h6ObedJK7cE3OAhQYO8UoXErxqGjVUBcSA5zjSZ1AS0T+WfGbbkQvuuqWCHOcclwX
	 W5gpYhALl/bNLGIc3xHulbFJ/GsEbF5OmgvdMK6uiooprT3vyf/HJjCvBK6wdvZemfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wyG7wZR3PDOH7LSsLVDaMTbpjHDP4q5JPFguLJgF6Pw=;
	b=p1gWxDwqYMOKry94dwnlHupo4UqV+ZedWmuPCcIEp2xbuEJ0mZyzXJTn3pG2SN2BSMFS
	 xH9QVnFhRkx3Uzm7Qbgmhjvd+huTcv+Z9quDMvo4LTorCGlpdmeWuYEv4Vp6e/xt2Lha8
	 haTScum5+uS6UD1ZrcbB5mv0gOUH7aoW80MnC1Amz8FyKk1pv9qqdsU1z5LKyWqoVTKju
	 F8kmVkY+KtkdVIKe+bb2aXNEKMj9Nit0Jka6ymBbvlv3QF+SxVvXxt7YurypJNt699Xx9
	 FGMTuT+aat43oT1tAXQs2ZNaPbpajVo2TJ79Uc5Sac0kFN7xS26pGyXLgHRco8ZH6ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SaVE7iQp;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD593606A6BA
	for <linux-samsung-soc@vger.kernel.org>; Tue,  8 Dec 2026 19:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD593606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SaVE7iQp
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5552e47aaaso12165566b.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 08 Dec 2026 11:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796758205; x=1797363005; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wyG7wZR3PDOH7LSsLVDaMTbpjHDP4q5JPFguLJgF6Pw=;
        b=SaVE7iQpIFvSoEHjx4goRMV/X2ns0mSmJc6P50SQ3DR1ez+MP2aACBhiDUJOtbg1v4
         Y08CbZeHMeJXmiU1e1bX7tuUq+Q/NjDW4BQQMATzv9y7BC2KDibUxCc3OPM1UhgOBITv
         MwR1V6Rphx6+XMq1Ds/LS+Ba6K6kKyU8d5W5Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758205; x=1797363005;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wyG7wZR3PDOH7LSsLVDaMTbpjHDP4q5JPFguLJgF6Pw=;
        b=DVxKh9kmqV+OzsoML+GH6SYiORIjerNVdOADSlK3oS/SJxoYf6qa/mqnuDonShMVfz
         5A1rqbpvyyjvOQ+EQkTSiiCPjI+52hx73kQB+iHMnKs6EPATA3NkBJuuXZ0cuQhKIRHf
         1vZnetdBj6sbhW4hZAiPy3U+irg2V/uM54vrKT6TNBRuVDVwOaTbvKN5ejpTLEmPF71c
         2jc45xtSpqVHYNkTZMNq3Tk0vqyXbIDv1PbexGTx3Te13hOchNmkdquESQ0x4rz1wRz1
         WAeRKtXLj/hwsiyco1dPsQSOPDsFw9jcWNgWcjJTBq77kl77ZbKbX6krasnpQS2EesPm
         OAzA==
X-Forwarded-Encrypted: i=1; AL+hErHxm/K3xKzRZjAlqHRrIOLjb+SlQAiMXtEiEu90LuLk+myotZd2hB/CxirBw2SvUhNVnVoJBl5/2DP1NXbhOHkLOA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+gBf7rtoi69GB70jysK0wTc/UZpi2djK4zxpVpaU/QWE4E+Zgs
	X9dHnTkOFtLKkQSceGyk5R2DIBuPdyDJ/a/Ww47jNkwu5DiryTPS1IzuFax/m7GBvfyLR4cw9gM
	K0T1JzIG6
X-Gm-Gg: AZFdTZf/WHGzeWiXCk6/i5mh8OeBmHNua4ACqmRqw8O8pOS1k3hA9T4L/hSL0fufN2H
	Pb5YQ57OY/qLQZAond5UnzOlS/XGaS4wpSdrOKL/GElf7zXg4L9VMFMUzgRgmfd75uOcCEln2n+
	+eN1+/OjGivUD6AFp7JRUQ61hPGe4ZljJwxDOt+4JxZ+AN2TXHnzpqObdK30lpP4SyLTC81cYtS
	ZuZKhOIxDgLbxEbJL35fAwaOkQwSZ1/JxrAqg0EOPDAwGK+LEhr6Z/opcv5tLh2zyvjzsEVFgWn
	tExCOJUypngQIGy1OKkdvQBQDSIcN0ajYGNH9Z5Z8rASkpt7F9eOpG9wFhnZWQXfJCUvPXtkktN
	+ig13eUnU5P7sxvVDovHa15mz2tBR/BKLJnn9hjTp2DShTC4vYNoGLyqSPlJhGjAZ5mmDRcMGrT
	qb3LljBG4oO/SAyD1jZEcCedoAc2dQ+HM9xnxJEl8QazGOoY2ee9Ov1k5nhwzUIEoE3YsS4iZt3
	M2S8YCm707pVcsTrctijBVYtnMczX4l61yDuIfG6m25PEayv470bwFrYM4XcXMBKtKgquQeRi/d
	rDmb6XQYe+BrUxM/N7/ijLNX3hViMXQwRfCgn43OmIweXmCyCRTl6Tm+yQYujWRiepRZv2ze7/9
	eKjO6qJ3lx7Rr
X-Received: by 2002:a17:906:5a94:b0:c55:46d2:ad04 with SMTP id a640c23a62f3a-c55961e63fbmr31590466b.38.1796758205238;
        Tue, 08 Dec 2026 11:30:05 -0800 (PST)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com. [209.85.128.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm5341366b.87.2026.12.08.11.30.04
        for <linux-samsung-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:30:04 -0800 (PST)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so755785e9.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 08 Dec 2026 11:30:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE2mhtRhr70Tmw7v1cbdtLKsNzhCqcOkkM1scT+hvF3OwvzhmVLe2L1JwJaVKvaxCt74IlO1YubTuNh62wBU9JJvA==@vger.kernel.org
X-Received: by 2002:a05:600c:a46:b0:4bb:e561:dda3 with SMTP id
 5b1f17b1804b1-4bc0ed3d1e2mr6885765e9.23.1796758203262; Tue, 08 Dec 2026
 11:30:03 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
 <20261206-drm-misc-next-manta-auxbus-v2-3-390b739ce0db@a-marquet.fr>
In-Reply-To: <20261206-drm-misc-next-manta-auxbus-v2-3-390b739ce0db@a-marquet.fr>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 11:29:51 -0800
X-Gmail-Original-Message-ID: <CAD=FV=X+Yra26iOocqzDUZhR=zkHWBesR9EPwx4qw1VeVmJtdw@mail.gmail.com>
X-Gm-Features: Aa3M54rKpr41ADhx1EPdlNg5f1MuofJ7uHMIBoml3_0FOBm61NIHlL3xI2mySZE
Message-ID: <CAD=FV=X+Yra26iOocqzDUZhR=zkHWBesR9EPwx4qw1VeVmJtdw@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] drm/panel-edp: put panel delays in lexical order
To: tb@a-marquet.fr
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Robert Foss <rfoss@kernel.org>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
	Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jingoo Han <jingoohan1@gmail.com>, Inki Dae <inki.dae@samsung.com>, 
	Inki Dae <daeinki@gmail.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
	Kyungmin Park <kyungmin.park@samsung.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Lukas Timmermann <linux@timmermann.space>, 
	Henrik Grimler <henrik@grimler.se>, Hendrik Noack <hendrik-noack@gmx.de>, 
	Nikita Zhandarovich <n.zhandarovich@fintech.ru>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sat, Dec 5, 2026 at 3:44=E2=80=AFPM Alexandre Marquet via B4 Relay
<devnull+tb.a-marquet.fr@kernel.org> wrote:
>
> From: Alexandre Marquet <tb@a-marquet.fr>
>
> No functional change. Ordering is actually pseudo-lexical, as numbers
> are compared as a whole (to get 1-2-10-20 rather than 1-10-2-20).
>
> Signed-off-by: Alexandre Marquet <tb@a-marquet.fr>
> ---
>  drivers/gpu/drm/panel/panel-edp.c | 136 +++++++++++++++++++-------------=
------
>  1 file changed, 68 insertions(+), 68 deletions(-)

Thanks for doing this!

Reviewed-by: Douglas Anderson <dianders@chromium.org>

Pushed to drm-misc-next:

[3/4] drm/panel-edp: put panel delays in lexical order
      commit: 570d9191b150d6bafe1c85ba9b36d01990c88179
