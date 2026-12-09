Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810885;
	b=VATv2mJ64+R2bsbkkHvYDKGZlSpbLxWppSX+9C7sLWZl3skYT8waexr5nvw1SxnI9m7Z
	 XqVf6YniEw5M6qEr7aRNFn1bEHUmF2L94G6Frvle5C9Tp2YlaazKq03Wc/fO+09MfrBjo
	 UkTIOxJuLpEEnH9lX+NJgrvKdgROG56MjHjateMzBGvh0AFkO3xiPv1z7zKE8/sN6iKkC
	 RBHScDthdwUk/FlPakd2EtWPHA455cfks1aMoOr+no32kFbRV/1c0vMqOcR/N+Ls8qm7A
	 1k6ON34XOgHZKVWE1SDg/cIR+qVYxakr0HeXS3bT0mFNKPRRlQpm0SL+kugiv50TdGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=;
	b=c4bRZZdHofzBl5+es5Pm19O+imbFWex0juA4ZKFDfb8zpDRidOzLKNUi2msdVqb82M+D
	 M2Z2IlIUgppYqx4KE9e5cPW473jfhuR6N50XZNHKxTZ4ZjvfV8NdVxCeQ9YG5Y6JjrLE+
	 Nv7SFCxnkE/SrDRDX7ZTdR2OjmU4EKXqch/OBnLmWIgAt3RHqyay5U/zRVRAOjaXkSATB
	 l8e2lPh347hiMeLyCUIb0Ogt+mysEcp8Gcudi07jOItGSE3ylRVr3FqcuPa5uw0KUpmcw
	 3AHwvc1gjyUQQyYTFpDUIE5kV0jO5IwCEo+mTRhEo3jlncp4E00xH+djzmx2am/eRdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BRgdB5VK;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C32606A33A
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 10:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44C32606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BRgdB5VK
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1077307f8f.0
        for <linux-samsung-soc@vger.kernel.org>; Wed, 09 Dec 2026 02:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796810882; x=1797415682; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=;
        b=BRgdB5VKgSqLuyHSB4GwlAI/CD6jg0TWTHPZNiTlgi/9yHUEKhGghDZUpzuBx+QtpT
         BxkzWnviISrqfyHPAsAuM5EVakv/vPWSVAOlMe8QMR8nRexT6ayu0sL9JOh/o3EIRbuK
         zP7FftWBEavvWwhAw6XauF1kRD0sB1Z3Vjhx6rDyq0zyZEwFuKZPQPvhXS+Iu2imLBiO
         l3pL268NfR3MtMKzUwb2EHN4k2xEqyJzi5jzXNVBk07VwBfyUG1LR9du+FUunu6LihnQ
         pVvh0kqbamJH9ZX32sIGJBfHAU0sbsiqGW+rt5wxiqpTxNuLP8A6HNj6TzyWw83qTCK2
         +8yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810882; x=1797415682;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=;
        b=vVUhd8AThXB/DNS7vOj21MkfllMhV9cyrTRoxs7RkpV0flAkJH+oofBvB5vpgHICB2
         fZK9poAKrKDDUGZNk41E0ujq5PiBQ/PXHB/S6ktbPBB65dOL0lNdGFGvIgUJxhdEwTJQ
         YkN+Wx1r3zpjgppAk4rlR6cWecBE9nZJEIGfIPvQFxd5JRl5ow1tLPHeLINKKlPglqI4
         nScsacJ6Nu6/rC0OQUyWvoGv9PVc+mJd82muLOB9zfiTw1mzi3YTLCINVMKIjyOPtoeU
         8bLfnj2B4f+GZV4hlasFkhi4hphZq0cBlk2FYLoxOuvejP+Rjq8mEdxkPDR1KdbFgXjS
         0p0w==
X-Forwarded-Encrypted: i=1; AL+hErHVY/ES2JDeMefeEbyxOYsR8LF+IZLlbpk0U36H+CUfqq24qtApZKcND8n4zKNbNH3pvipS8MxCuB/qAJAY1GR4Iw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF9e91NXE2pdTNOQKPQhtQQgUxeW6PUnilnuE7IIssvCJdtcVTk
	k/kM4SFGK2BzLCzZiTSClQVPzjDeU6K8gW10Ek3Y1UzsE4KSK/nJQ2sj7Gjv44IYsRo=
X-Gm-Gg: AZFdTZdOd4B8PjGq8YPZFj3GyhTh+hZWMgEP03zZHxa0GxK9A/sFzXm9q6Vo31TwheM
	Y3RIoZgaDLziO3ekPYtmsWrMU85RJU2uZGXivOHvH7D7qLAJWHuBztZHxfB8WxG7bsEiRjS02X9
	tiVRzmqwqmJj+BxNsRDjkiaGBECAL04/twyVmygDhOjWaPNtDgzfhQF/X6y2ehyDlZ2M0CZQYtp
	s3bCSpBuruNN9tyIXVBossDDX5Rv66v3BH9wXUl9rS2S8ctQjYjBvCrXkFLBRYF8NiAE0gd8dO+
	4JuGjkmDxJOY3AhW0JaKczFKgr/kgCuPuo9sYwsMUabTQ37hao8rG6cLd+FN+E/optNrSZl37p8
	K2MWCOsTZNp1Y1NxTk5HXf4srcOQIn2F5bxVJsemB6ffyrMmx11XoaceXpIauerZdc4gD3eMtQ9
	Fl7+uy9eBW3JG6BDWdQu04d5OxKElUaa6BSmYQvFOP1fZg1PjLw0BPRl9CGQr8QdTyvSdWuqKFY
	YENN1LtNeXSjW1tESA1ZLdEPfi0KAJ+AavlqCDH1aNRAAJMMr5nhCyA2r5pd4b+1RABsiWU9kyK
	IGRTGqKw3LPZidEJWJbeToAH5GHLz0bcANX3fPAyGwAidB0udZ1klFevtaMN5UibbStN/TIYMb3
	GYrvgdW0/0VjNsAiK4RK+Q8o3yZsY4UYD0aei
X-Received: by 2002:a05:6000:4310:b0:4d0:3569:698e with SMTP id ffacd0b85a97d-4e04622ee80mr3892853f8f.7.1796810882456;
        Wed, 09 Dec 2026 02:08:02 -0800 (PST)
Received: from localhost (p200300f65f125a08a4473fdbf8a76269.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:a447:3fdb:f8a7:6269])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e027be5a54sm5423872f8f.11.2026.12.09.02.08.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:08:01 -0800 (PST)
Date: Wed, 9 Dec 2026 11:07:59 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>
To: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Ajay Neeli <ajay.neeli@amd.com>, Christian Marangi <ansuelsmth@gmail.com>, 
	Josua Mayer <josua@solid-run.com>, Enrico Zanda <e.zanda1@gmail.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Abdurrahman Hussain <abdurrahman@nexthop.ai>, 
	linux-i2c@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, imx@lists.linux.dev, openbmc@lists.ozlabs.org, 
	linux-omap@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, Codrin Ciubotariu <codrin.ciubotariu@microchip.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Claudiu Beznea <claudiu.beznea@tuxon.dev>, Michal Simek <michal.simek@amd.com>, 
	Jochen Friedrich <jochen@scram.de>, Bartosz Golaszewski <brgl@kernel.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>, 
	Bin Du <bin.du@amd.com>, Paul Cercueil <paul@crapouillou.net>, Stefan Roese <sr@denx.de>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
	Peter Korsgaard <peter@korsgaard.com>, Andrew Lunn <andrew@lunn.ch>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, 
	Tony Lindgren <tony@atomide.com>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, Vignesh R <vigneshr@ti.com>, 
	Heiko Stuebner <heiko@sntech.de>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, 
	Alain Volmat <alain.volmat@foss.st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
Message-ID: <axkmC28zw2eCITcj@monoceros>
References: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
 <179673403185.1250497.15124791351020476700.b4-review@b4>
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
	protocol="application/pgp-signature"; boundary="sf6oh6uusqbf3gh7"
Content-Disposition: inline
In-Reply-To: <179673403185.1250497.15124791351020476700.b4-review@b4>


--sf6oh6uusqbf3gh7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
MIME-Version: 1.0

Hello Thomas,

On Tue, Dec 08, 2026 at 01:47:11PM +0100, Thomas Richard (congatec GmbH) wr=
ote:
> > [stripped 6 lines of commit log]
> >
> > [stripped 99 lines of patch content that is irrelevant to this mail]
> > diff --git a/drivers/i2c/busses/i2c-cgbc.c b/drivers/i2c/busses/i2c-cgb=
c.c
> > index 164be9b99eb3..5f599637275d 100644
> > --- a/drivers/i2c/busses/i2c-cgbc.c
> > +++ b/drivers/i2c/busses/i2c-cgbc.c
> > [stripped 52 lines of changes to i2c-cgbc.c]
> > [stripped another 749 lines of irrelevant patch content
>=20
> Reviewed-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com> =
# i2c-cgbc.c

It's not helpful to keep the complete patch (touching 24 files) just to
add a R-b line for a single file not even near the reviewed file. Please
strip your replies in the future, that saves precious internet bits and
(more importantly) allows all the readers of your reply to quick get
your intention without scrolling through over 800 lines to find your new
content.

If you want keep the diff for i2c-cgbc.c that's fine for me, but the parts
that you don't refer to should definitively get dropped on reply.

Thanks
Uwe

--sf6oh6uusqbf3gh7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZKHwACgkQj4D7WH0S
/k6wSwf/aTVdlNSpxIE4PvB7QCqYtabuM9CWen3AgJg/L6hlyRYzmx3k/sMvDMDW
OQkQu7kXOOuWlZ2JabZ6El0lS8kv39xoBEMWU8MedhHtxOjen2iNWvGwMwdRffOh
2BGyJXvAimDHxgya6RaKn0aY39ktpwJ3is5JnbnpD43BxKtaFkxu+Z5bpv/Z9XvH
bqbK2CnmtNOTXvTep8Poszrw61A4Zzp1kfGKaqimr9VYqd1qlRDqgb40yX6hhNwt
FR5TADfO3QbF3VFPPd/EveYQMyiYrTV4dPmrf1vyT29McKC4XocrGuQxOi+Ocj9t
v6G4tPE+RfHDhn5Peldm+Uys15SyNQ==
=uOCk
-----END PGP SIGNATURE-----

--sf6oh6uusqbf3gh7--
