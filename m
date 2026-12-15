Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328583;
	b=MLR3sh4eL7bedGmj2qypyAYgj7y6swhiTWfgqQg0WUhbvqWQ0CkK2XrPi9roTRUfhanj
	 kqksUkid6lmyI8Iy8jtOvXoZ0gk6w3nH6gz3HfYV/kYVDwDXSIjBn/a6mxTg3p6CWxvVf
	 4ROCTeJQdgC/bhp3D+Ig7IKnqvj3MLxmPftaulqfZMeDMuVnhF15vnV7CECe//86TNW3V
	 7ITZ6Bmw6umXieqJtj7ls79ImQe2uLeFrjAa0aaP/wRFW6fRqqlS/bQZ1laaPLAOxGSPv
	 t85plsWbLyzwh+HSCMGpasIE2bRP+yy7HNhWyUOAb6GumXFxceE+5/YSsHOwu9GNgbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=cZtLRe86eY/AO55U+HUMNP/0wRxUkPhh8UL+SePyv/0=;
	b=06YQJCc1LH3IrnFzZ+NLtYXJCfUNyJ9DOAia5DZElv32ZI1Z/PdOzEDT8IQXdUAKewYu
	 3YdDYKwd8cB8BlaLQ/gCrAsOkXuMDZ6hFh0qRpucE7GPkCKirSRoI7Pu7rVdGEVkO0ETe
	 DXS3xBYHIz96rE412ihDt5TtndxxWHpwiuqquqBsquBd6FaDhArgmsA1Ql/etY2PhroT0
	 BzTZOSprD8nmmnp3O1CIPrbC2OfQhknlDbgdQOG3Kreec6KzdWjLVYF+zxSsoC3AO2sVB
	 sRDJfawut7X0keQgdfeIveWNIWdryC3aH7yLedokjOtaOxlB66V0t0cB7ViCkNoOClQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YI61R8bd;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4B8606A322
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 09:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA4B8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YI61R8bd
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so4625805e9.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 01:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797328580; x=1797933380; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cZtLRe86eY/AO55U+HUMNP/0wRxUkPhh8UL+SePyv/0=;
        b=YI61R8bdsyqXoOihqaHgxgzP2yJPpi0Pohn9nEaRNOuw63qRPf3k72HKCPpkf9I08i
         7V3QBWwzaw/DRdSWD+mDvExuvapwkXkw2WJtvJNvubWMAAHl184EBkfT3ZSzNeXMTuSd
         c2PRnEgF9ARQ2ZdSs0VaeF93UcxDwBLeG24PycSDhnnqVvr9eVGz5twp5zjxxWaKKiFB
         1E4w/dESbgdTU035928stKGusufeKYwcVIIwXnuv06vP2RRSuWPet5DPOy6uDM9Zt6e/
         KuYED3XPc2w840X5B4Tq7u6Uh4RntHYd2ctWxn2NpTgmSKOri7XWVcboLRhIrdaSut9R
         ZU2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328580; x=1797933380;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZtLRe86eY/AO55U+HUMNP/0wRxUkPhh8UL+SePyv/0=;
        b=YskXJQZ6bpoGM2f/GR+0pu7Src4ywNE5louDZgiDNaL2sgBPljaF5q+vWDK45Fi5Kh
         G9yoLlah+7SeDhl8fmszb8uql98yuxo0fLDYgK8QeGx6OfkX0fpzWcLH6FpuNtr58cWX
         4KYkazywGp2sPNE42Zsno+WkAKaMSJNW2VEEWtV0uGAWUwDotIdl/fqAjZ0nb9Hjnk9d
         hIKugz7SQ3+yr/pfMSk0etit8fRhcqAwD9S3EQwDWZiU6ll+phpvCqP2fGSYIlQDluhi
         RqHCUIh/a2j/lpVI3BBA8qYMU4YeNV3buaZSuGPNmr8qhU2hxiH/KposaMURksHbbJlJ
         MYsA==
X-Forwarded-Encrypted: i=1; AL+hErFFDblRDde5fzT/OZkNdPPB8IttD2LRKbUZ/LaMhs5JVk45QsG8wMoBnE+PeZL8q1uFbUP2cWSwNGeOAP4Mx3O5bg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/weDmelBJSzADR/d9/yzIkWHjEqtlmqisGlyFhA2NFPEGt4sKC
	dqB4lKxE1NDf82zmyMuNknChB1lv9UO4MN6xXwOiHAb/L+MI4JV5Epip5CJLHRQV3RY=
X-Gm-Gg: AZFdTZfVcgPonr2E4NKI5kbqxDY4Q2cGe8ZhWIxfCTl/MslkBaBheEGhi1/NwyC0TxV
	4RBfwO6ii+ePTSU6dUQsOJ2tgZOgFDA6+bDQEytiS0aGQsCF8kbcDOXzLcBod7IyQiIxNCV7f+G
	fsff6Kf+D46FMe3LCS3scElkL3h+sbMRJooWBBfx9692kWd1aGG2sP/AhwLmLZVk4GtlvfKB9Cz
	VkFgHvmYYponNjbu6pq0u5b0PubPCwHxnOORvneRhOcDdvNtgepvmxWQliEUzc39FzVFDn8h8Pq
	3aCyzh3xgum2aulzdyARjXq7fRsaTUODtOi/a9UFFV6nkODRD0d7gxrnaQd4XR9DRvUz1stk61v
	NREgN3oQptHeOjxWGzIiBCDQXs5lOJ4eZDNuoLIo6QJbIrM7FsIWcgE8V/nAFgZvqfxhmzojx6j
	VIwHuRr7YbmMOurnDFlJUFJNifZaCfYzZNlNCObEFA/SPNBzMkLGSBF8dwnC8hrx5pT965pnVdH
	qGS+OVuhv0eVj6kTXjMi8gKA3GYb2JzkqaFkF54CL2a5nsgNCvwjf1rD45RSit8hC48RbRXj8fY
	c7xvOTz67xqprnzXfIeahthx5+Zu8CyMg0s8zvtBVsWV9BYOC08TZBO4FlOPazBBR+KM898a7VO
	xnAYoPOgtygD2CHIcDnb3+jv7pp4Weo1e6IRRpw==
X-Received: by 2002:a05:600c:4e08:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bc368921aamr162845455e9.18.1797328580188;
        Tue, 15 Dec 2026 01:56:20 -0800 (PST)
Received: from localhost (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm91013855e9.15.2026.12.15.01.56.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:56:19 -0800 (PST)
Date: Tue, 15 Dec 2026 10:56:17 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
	Mario Limonciello <mario.limonciello@amd.com>, "Mario Limonciello (AMD)" <superm1@kernel.org>, 
	"Yo-Jung Leo Lin (AMD)" <Leo.Lin@amd.com>, Hugo Sales <hugo@hsal.es>, Wentao Liang <vulab@iscas.ac.cn>, 
	Zhigang Luo <Zhigang.Luo@amd.com>, Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>, 
	amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	Marcus Folkesson <marcus.folkesson@gmail.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	David Lechner <david@lechnology.com>, Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>, 
	Alex Lanzano <lanzano.alex@gmail.com>, LiangCheng Wang <zaq14760@gmail.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Dave Airlie <airlied@redhat.com>, 
	Jani Nikula <jani.nikula@intel.com>, Kees Cook <kees+treewide@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
	Linus Walleij <linusw@kernel.org>, Jagan Teki <jagan@amarulasolutions.com>, 
	Iker Pedrosa <ikerpedrosam@gmail.com>, Lyude Paul <lyude@redhat.com>, 
	Danilo Krummrich <dakr@kernel.org>, nouveau@lists.freedesktop.org, 
	Dave Stevenson <dave.stevenson@raspberrypi.com>, =?utf-8?B?TWHDrXJh?= Canal <mcanal@igalia.com>, 
	Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Jocelyn Falempe <jfalempe@redhat.com>, 
	Yongbang Shi <shiyongbang@huawei.com>, Tian Tao <tiantao6@hisilicon.com>, 
	Xinwei Kong <kong.kongxinwei@hisilicon.com>, Sasha Finkelstein <k@chaosmail.tech>, 
	Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>, asahi@lists.linux.dev, 
	linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
	linux-riscv@lists.infradead.org, etnaviv@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org, 
	intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
	imagination@lists.freedesktop.org, linux-mips@vger.kernel.org, lima@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org, virtualization@lists.linux.dev, 
	spice-devel@lists.freedesktop.org, linux-renesas-soc@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org
Subject: Re: [PATCH v1 0/9] drm: Improvements around device-id arrays
Message-ID: <ayEMMoFKaPA4fFuW@monoceros>
References: <cover.1795002467.git.ukleinek@kernel.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="6wmesjc76ke5t6xp"
Content-Disposition: inline
In-Reply-To: <cover.1795002467.git.ukleinek@kernel.org>


--6wmesjc76ke5t6xp
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 0/9] drm: Improvements around device-id arrays
MIME-Version: 1.0

Hello,

On Wed, Nov 18, 2026 at 01:08:07PM +0100, Uwe Kleine-K=F6nig wrote:
> the motivation for this series is the wish to replace .driver_data in
> various *_device_id structs by an anonymous union. See
> https://lore.kernel.org/all/cover.1780048925.git.u.kleine-koenig@baylibre=
=2Ecom/
> for the idea behind that and the added benefit.
>=20
> This bases on top of yesterday's next. (Note:
> https://lore.kernel.org/all/cover.1794469153.git.u.kleine-koenig@baylibre=
=2Ecom/
> is also needed for my quest, but this is orthogonal to this series.)
>=20
> I didn't split the patches per driver or maintainer team, and I hope I
> don't need to because that is quite some effort for very little gain.
> I'm happy to provide a stable branch for the unsplit series if desired.
> For that I'd rebase on top of v7.4-rc1 in the hope that there aren't too
> many changes that were introduced after that point that need adaption
> here.
>=20
> All but the last patch is necessary to progress with the quest pointed
> out above. If you consider the last patch churn, that's fine for me,
> just drop it then.
>=20
> I didn't add everyone to Cc: who was emitted by get_maintainer.pl to not
> trigger mail server limits. Even only keeping maintainers and lists was t=
oo
> much.

I got mostly positive feedback for this series, only some concerns about
patch #9 that I don't care about much (the patch, not the concerns) and
which also isn't needed for my quest described above. What is the
maintainer opinion here? Should these go in all together? Or should I
prod the respective submaintainer given that the patches #1 - #8 have no
interdependencies? Would you prefer a pull-request?

The series isn't applicable to next-20261214, due to commit
86808ff9b455 ("drm/panel: ilitek-ili9881c: add Mingjun MJ070BI30IA2").
The conflict is simple to resolve:

diff --cc drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
index 0854c4cf7ebd,bdbe1fe9c879..000000000000
--- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
+++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
@@@ -3145,9 -2924,8 +3145,9 @@@ static const struct of_device_id ili988
  	{ .compatible =3D "wanchanglong,w552946aba", .data =3D &w552946aba_desc =
},
  	{ .compatible =3D "waveshare,7.0-dsi-touch-a", .data =3D &waveshare_7inc=
h_a_desc },
  	{ .compatible =3D "ampire,am8001280g", .data =3D &am8001280g_desc },
 +	{ .compatible =3D "mingjun,mj070bi30ia2", .data =3D &mj070bi30ia2_desc },
- 	{ .compatible =3D "raspberrypi,dsi-5inch", &rpi_5inch_desc },
- 	{ .compatible =3D "raspberrypi,dsi-7inch", &rpi_7inch_desc },
+ 	{ .compatible =3D "raspberrypi,dsi-5inch", .data =3D &rpi_5inch_desc },
+ 	{ .compatible =3D "raspberrypi,dsi-7inch", .data =3D &rpi_7inch_desc },
  	{ }
  };
  MODULE_DEVICE_TABLE(of, ili9881c_of_match);

Should I resend?

Best regards
Uwe

--6wmesjc76ke5t6xp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmshDr8ACgkQj4D7WH0S
/k6dIQf/dqWzmDeji8JGZBvyjBa4oTxO1dVRYHJLIBq2+K71lQ11B3wfKHoSHWLU
89Eop+UNFSjGDW1yJPWMBtPDFDvyrJEZCdGkEbc6ho5rs+LFQz/ouBzgUrhSoBzt
n1fq9qNS6KoGD0M3Q4+9rWm7/io9jmhQM62qEZuBIOugDdoOPPN/GdYDX04VAYMp
NqlV8tBh00aUGjn4++UFXPboedKuk/Lc21fYDBr96+URWiFQn0g4KoUeUU9Qhyfp
m0Es/A21O36hxMxPjL4ihctWe2oiBP1szPl7BEuUhWmFlS441V0nvI/8poJs1auj
Ct9cPMsWIsbZpnCWKv3TSrkkMQhM8g==
=0HY4
-----END PGP SIGNATURE-----

--6wmesjc76ke5t6xp--
