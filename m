Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758507;
	b=Q7sqn8MBliRRHZPUlPda11NEdkd7WLH0vsimmZNAylfyE6kl4ub2Dv+H387I4TOzSh5D
	 w2Hyz9XJUYMlRL9038G1hc3slhqbW8MiXKzOm8bftxlYxn6hCwQ8lO6SW49XdZxlqM21V
	 MAJjQBQg8Hroo2z5U7HZ9U09k675wLB9Y9hWMep2uM0ah9/yZF9afLalu+6CPoXs2NH49
	 hVsMfpy0/QSGIze4j/2J1f0Mn206mJjq7rwl8aHos4w4SK94xk6NDbgAxAD9MDKFAnqrJ
	 Y/UqEjE4mzfFbCGz3GU8jdFsVi2jQkOUBW7kSBYUPiecXsbl7i769D8GdzsTlAR7vFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7kf3wD9ISLy3kix5RqFJuVpy5Ms9KDnThRBz2FBx6tw=;
	b=nyzrpJreRzTg0VtbhSnu6g4FgVYGl7n2/iZBLKbGC7Pqght/636eOyNCu+ROv+56dxbQ
	 IVvNlCdr7bqnF8EA6PKX24fkF+Ed1F6MJC/5CTTgiRJk05SUfsjOV1r53DLN/qXUBeN5M
	 sFV2SHnsPscK9UYc/lV8Y5uuTLglgweXJ/6HDirbBtcsUaSwwcBFVHnkRiIPauMYAB+DA
	 eLAR0UFbfJRXHH6PfZw+Yyx6y8PRiurWTudvjD/W0OhNeTHOlz8aEGV/KKDkFUVrgAsYq
	 GQlUHU3hM4hTGrZfyEzLgK6XZDmTfoOHtwqyg3c9Zrq90/0a7vhCTIYkOsmOFri+ogA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="S/DlZbLf";
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C59BE606A32D
	for <linux-samsung-soc@vger.kernel.org>; Tue,  8 Dec 2026 19:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C59BE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=S/DlZbLf
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5572edd73cso13310766b.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 08 Dec 2026 11:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796758505; x=1797363305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7kf3wD9ISLy3kix5RqFJuVpy5Ms9KDnThRBz2FBx6tw=;
        b=S/DlZbLfYOBPw20jS1Z0XJ7WTf8HmD4cplr2k9mttncBn+E3aY1wJOyA8CYSBSUy/b
         E6p47D/SteG26d60rMtwhcZVKkuavzJmPgCFJwzn69URmYhkdQZxUHzKSj3S1TS/xKL0
         /IN3auTOhup3YLNU8nGRjQU0SxAXqAo92CeHA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758505; x=1797363305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7kf3wD9ISLy3kix5RqFJuVpy5Ms9KDnThRBz2FBx6tw=;
        b=M3vbm95IfUCk8RSHcfXjNyyvTPw9kAFj4iBzmwTNq69BBOju3HhK+i4IEgtZZJulsn
         WxGzu5gWvxCk9Czp4UluAy2UrGyme9lwdWYTURQE25mcKOVHqj6CrHt9lwrBYqq5pavj
         fo/6hzILDW2Lk534p4nb9/P5r5b3PvrZ7JySUB5WiLWVbfQzrfL0vs4OTS2/907x6SD1
         oQu6ZVAKbtUK6PNtTH8tgdf5WzTJBPcedrfWOeoxmh69Z28bjkDqQDW7wZYzo2N76bMz
         NZqF/T2M3xwM27APUDTRbY8n8GXqwZoIAz2m5Coh2uVQy+WhCuFAndBLTM+Kk8ZrBnt/
         8cgg==
X-Forwarded-Encrypted: i=1; AL+hErFnaxBNTveFCJy8aaEmhrfSK/5sCQSPSgfOCTtnyY7M7Po5LaUss+FQwYMLTXjvrksIrMUBgeK6/MMbSy1ls6pqvw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+FYCIc0ujJ9ptNPmnzjfOAlsu1NTGxHkNxXEuQc4e6g9dUqjFZ
	zhgUw4LX9LYRi2V42ukiKpy50pGFk7ORyx/Bk9VyYDOY/e7FEcOfirTKjRW9eJcoJx1Nqkbz0c1
	uBozVxmeA
X-Gm-Gg: AZFdTZf1mgmTJmWZqpaiSXOCx/tnLhbJgwzGhP2iXxUlBzJ41LMS4XxvO/li5OkM+57
	fgq4lHuSlIWsJ8rKtTb+D/C67R97kmlcUkbcLGxz4A6eJwe30KtOnmoiyE0LtdNfWwOQ0YRCTKq
	MFgSpKSYytCt/6hJLXJTcKdSrqbi5cBJcyAgnDjCpvnrMQWmg/5yT9faKjRcbN45sWFzFhEyUdL
	3KFQa2F8Svlt+XV8+9tBep8yA9lDkDo91RFGNvUSqFvk62VhIsNgNHvrhDuydwkq0TwmJfZoX9+
	gg2Bk3cCXpFvizLNDxB0onHpAmXBuGEvFfBrT8pRDbpP1QhCW0m4RY+LsjcuuFkUb96FLhy7WEt
	q3Hp/JJS9AGp7df/aZ5hCbsZn5QtdppJCgpiKSu8TOnwJ4DfDwg8wt6dGj2uJDoxQijKIa1aOL1
	GSvq4K/MBVRTMZT+Xx7dtiCDH8+CTuQVAWmzAUx148m2ZBeU0ipsJZuC/duezPG/MonzJOd1Ke0
	wO0xR+k50JtPqvhtc+QeaFqf4175h0JfgPK+8vBPl3xMcKR9/YZP5VjbhIsN9RC52ZAOkH5NM9e
	WZJ26v981zfBe9kG5SDJKq/MZUa+HtsHMHyvwLE+1rcpoazoFzfQdrO6fw+RtiDbByY=
X-Received: by 2002:a17:907:1b02:b0:c55:913c:f80b with SMTP id a640c23a62f3a-c5596459af3mr41330866b.22.1796758505065;
        Tue, 08 Dec 2026 11:35:05 -0800 (PST)
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com. [209.85.208.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c10919sm5660166b.47.2026.12.08.11.35.04
        for <linux-samsung-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:35:04 -0800 (PST)
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso159925a12.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 08 Dec 2026 11:35:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHYTTY6JzvG3+4fmcpYvcvjJvs7URJ53CcqvcrHhbsF1FlNxqyXH9yqxNzWEbLBRlWUPTSn2NfHiFgH3CLqIo4cKg==@vger.kernel.org
X-Received: by 2002:a05:6000:2887:b0:4a7:557:fc0 with SMTP id
 ffacd0b85a97d-4e048983425mr649227f8f.32.1796758168999; Tue, 08 Dec 2026
 11:29:28 -0800 (PST)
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
 <20261206-drm-misc-next-manta-auxbus-v2-4-390b739ce0db@a-marquet.fr>
In-Reply-To: <20261206-drm-misc-next-manta-auxbus-v2-4-390b739ce0db@a-marquet.fr>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 11:29:17 -0800
X-Gmail-Original-Message-ID: <CAD=FV=VqpMBJQ2H-TTxAuwA-VKHEa+0fH6PBoKspPP29rh_7fQ@mail.gmail.com>
X-Gm-Features: Aa3M54ohTpmCZAkg2TiKYWBWeaM_UVxBr-x1dLYpqSa2Plrx4pUZSnJ3QPXxUjI
Message-ID: <CAD=FV=VqpMBJQ2H-TTxAuwA-VKHEa+0fH6PBoKspPP29rh_7fQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] drm/panel-edp: Add SEC LTL101DL02-002 panel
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
> Add an entry for the eDP SEC LTL101DL02-002 panel used in
> google-manta.
>
> Delays were matched from the code of the downstream kernel that shipped
> with the device, which waits:
>  - at least 500ms before toggling the power-on GPIO: matched to
>    .unprepare.
>  - 200ms after toggling the power-on GPIO: matched to .hpd_absent.
>  - 97ms before toggling the backlight power-on GPIO: matched to .enable.
>
> Raw EDID dump:
>
> 00 ff ff ff ff ff ff 00 4c a3 0f 9c 00 00 00 00
> 05 0e 01 03 80 21 19 78 0a 87 fe 98 57 51 8c 27
> 21 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
> 01 01 01 01 01 01 14 69 00 a0 a0 40 2e 60 30 20
> 36 00 1e d6 10 00 00 19 00 00 00 00 00 00 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 9e
>
> Signed-off-by: Alexandre Marquet <tb@a-marquet.fr>
> ---
>  drivers/gpu/drm/panel/panel-edp.c | 8 ++++++++
>  1 file changed, 8 insertions(+)

Reviewed-by: Douglas Anderson <dianders@chromium.org>

Pushed to drm-misc-next:

[4/4] drm/panel-edp: Add SEC LTL101DL02-002 panel
      commit: 2e9292a0e30062868b1caaa8335a8d3991a3a631
