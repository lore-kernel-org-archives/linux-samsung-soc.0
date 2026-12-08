Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753353;
	b=Qjn3DNoBNy0t0M3Fo1se+ACGwhE1Ra9MuR8XP7WY0POZDezuYm7kknhwtPifS1dbtN0U
	 6c5AVkErrogZCWSbPMrMSoPn4G3yHuv0ZKOOYJO4Caosf1vosTJg5cl7vN9zLUG//VJV1
	 t0KB9cXcGHqtffdgIqfN/dA0DSRvUjPAmuu9UVzK+oUCi40wjpDfKzCvP9DJRvUjSt91D
	 qFa0rWbkqZhfBh/Fk4eRm+t/DeD7YeixQ7TpwZPzxm1drmrCWOObU7zYTMfxpgTeclf93
	 18qvQst+HTcsF45guM+a1KcR5oAWYVS2UdRsLAu0zPWoxzBeZ3TjEAyaVg4+ztIgs2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uLwkAfN4RREdrknCiZ93D48D1lMNUJbFSocx99DZ65s=;
	b=nKG/c5yZSZHPADl+9JG+Cz0DEH2Up1ghAZSf/SFEeIkibRCwvBRhfGRoEefNbXTmoE2O
	 7/3E/fStjOB+iu7BgpkljojBjenXZH4KxG5Wl/1pw6YatDNuKunjhOjHO3Nf8KxKWVICS
	 NOdYTkUu/k6h01LMq9isx5dMnF2vS7+sfGuwNYBomYDsALth4RgUptXjWfVZx9rIvR74w
	 rLwnZL30CaFRhDsARfSY+SMub2os1Gd6kPfIOp5T0kMJvx8ZcxSHQXuIpuvxn3LySnTvG
	 gIXTqFNJWS2Bgc+VBJ7dgwNITRitnvvq1Q/VUC/HB+lfrKvVGxzkihp7JUjwD61uH9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="LBnU/1R3";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE02606A32D
	for <linux-samsung-soc@vger.kernel.org>; Tue,  8 Dec 2026 18:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCE02606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LBnU/1R3
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso156647f8f.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 08 Dec 2026 10:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796753351; x=1797358151; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uLwkAfN4RREdrknCiZ93D48D1lMNUJbFSocx99DZ65s=;
        b=LBnU/1R3ZPZWnRZNbfMKWkaYR0uRXWZ97QjFKIKcA3hcJYxAYIT6Uedbx/56M+cFOK
         0SYFID1/SHTGnWhMBtxXJnE/A8IBvph663GclKqfGv++r1z5dpFJTSCi0Pn1fne9M5hX
         QN4LaakVJF7xnkt+NqKstGo0G08dZSxDQZAJMkFrz9HaFgCsMakr60N/V+x3egOjmjt3
         oJRlIzWoPdy/2YHP/tIRJZIXgyRJy86ItuAf+j66GdFHr1FN8ezm9q6h6OWlueFBABs8
         nULcqdwAPjLq11r0uhTSeIICFYZLgtAXrtQn4++Hyyo7J6iqfy1aaPj+RmsF/gPxccSS
         6ASw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753351; x=1797358151;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uLwkAfN4RREdrknCiZ93D48D1lMNUJbFSocx99DZ65s=;
        b=RL93V0uTJ9rUTXQuaHMc6Ybb8bgRqSB6/QjazUJtWelFTLTV3ufDDezAeDF1f6e4GF
         QfUdC2RM5s6RJXSxJE8k92fPKKUSZ9Pu9myyyeoKEIGArFR63joRMlfwMSQRXvpOhQms
         qU1kW4UkmkUshMM2oCZ5BeOD4r/fUGsqhguz8EyvoG3Bv9GiYxGo8eQrcNU4v7YobvKa
         b9OoRm8AgPPiu/fdQ/7gG5wgDu8c6T/lB3eN/eJBYi+QfLsJ+B2Pjy3ykWPhixkureG2
         hEN4CGH85/FqRcIb+mHmw7v4EpDPf468L8ANDwpVzlcZ0LjlEh4oL8IAzMaMQSeXbSAS
         xi1A==
X-Forwarded-Encrypted: i=1; AL+hErHrWQL3ftBBiPRP74df3YnDOLhorgTXjEKeV/oGgTAoV1xo+fo/QMQU7KLq+tUPmL29aynE2ZttQYk6bzNjTK1bng==@vger.kernel.org
X-Gm-Message-State: APuU4Z9fFKYEbu95JaH6pctdmyURnwrZmVTK8KRN5ssZCf3fPdECvPt7
	FWgmQtwxKZNST01sGoS6M9oj6+x3ixxMtEbWXcam8CGCIAECjdknaBAAEUsJgcH33Ic=
X-Gm-Gg: AZFdTZcgkigE2DsX5xlM1xcUc9U+lGsIHqZ3ifKSqU9JB7/31KiLEiPeS2LVM9PRu9A
	igVJnWsoWGuDxiOxU9G6guSE2FqjWO/p4kpbeyEbuE2nItedFSiOhuLHYfIlRe36U+bSqtl4Ke0
	T+qWAUVHQoLRGWfk+pCHYxZDFji3hCwYmtAgce9pmrolvx3NZN26F3HkTx9vnURzHi8rD6Ee/VX
	EbWcRmXydJoR4nRoP+T1XWC8xsxcqeDvmLWof+YKzByPFOLPHFeeg+SefU17epPn3+9qDdz3vNY
	uApK6tMniVUuzVBiyVI0Yyf38aZc473aAN8d7guSQWAonrQ4saP3z4ulaTWLpwwHiJIJ74XxGHF
	w3qmeScyX9byqP8bc2glxuGgd7eanzEZRH+xgl1k8F+Gm4qTvtZVVG41cf4wMsbPiC0bpjvPAPg
	REOhimM023dlB3Kc88Zu0/2EeAZlj6/LreF6jtjDPQoHba1UQ+mlb/Ei2O2bnmrjeHawGde1XIE
	Q0BTT3jgJhD0FEBOKU32UX2CMNV6vGemH57tLoW3rTyCY69lxk9UjOFAqXNEOIvRsjr7vD8CTfw
	O9vfMMqzECKT1xDdHzh96x/dTysoYGCBetb1zKaKZHOY/XNkgnMDQuM=
X-Received: by 2002:a05:600c:3f0d:b0:4bb:76f6:d23a with SMTP id 5b1f17b1804b1-4bc0ed3d1b5mr2615025e9.21.1796753351096;
        Tue, 08 Dec 2026 10:09:11 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc0eca7d13sm3110875e9.8.2026.12.08.10.09.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:09:10 -0800 (PST)
Date: Tue, 8 Dec 2026 19:09:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Douglas Anderson <dianders@chromium.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Lucas Wei <lucaswei@google.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Joonwon Kang <joonwonkang@google.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Subhash Jadavani <sjadavani@google.com>, 
	Peter Griffin <peter.griffin@linaro.org>, =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, Conor Dooley <conor+dt@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Kees Cook <kees@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v3 0/4] mailbox: Improve the mbox core then introduce the
 goog-mba driver
Message-ID: <axhGlm0Ju-qFYsfm@monoceros>
References: <20261207221902.1761867-1-dianders@chromium.org>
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
	protocol="application/pgp-signature"; boundary="u373kyqiogp3jmtj"
Content-Disposition: inline
In-Reply-To: <20261207221902.1761867-1-dianders@chromium.org>


--u373kyqiogp3jmtj
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 0/4] mailbox: Improve the mbox core then introduce the
 goog-mba driver
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 02:17:55PM -0800, Douglas Anderson wrote:
> - Remove unused headers/macros, add direct includes, drop double blank
>   line, use unsigned loop counters, and rename platform_driver to
>   goog_mba_driver (Jassi).

I guess due to "add direct includes" the driver grew an include of
<linux/mod_devicetable.h> in patch #4. That is wrong, please drop that
again. If you want full IWYU only include <linux/device-id/of.h>
instead. But IMHO better rely on <linux/platform_device.h> to provide
of_device_id and just drop <linux/mod_devicetable.h>.

<linux/mod_devicetable.h> is a dependency hog and I work on deleting
it.

Best regards
Uwe

--u373kyqiogp3jmtj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsYR8AACgkQj4D7WH0S
/k7s3AgAt81JPq8V7E5VAX6lKmUxK9/UWJZHhq2d5+JgVgxfjP8gHtkopF7epleh
qzJ4ODeyuRqv5NLBbAXSRQ6Lu7EPHFRGvBw53RTexqvpSNkecoQG9OSa5tnklIHW
YoXs+KhtBUt5Z/bFGSfwiURj8ASPA53MW6fAZYX3qjTHH2AWbyQ3AQZwLV4vch9Q
KYuPqKRyfpvDCvnw8mQiM2sgvgH7ML270RyPMXj8uyuAEM3f/gKz0fDh+33kiGRk
udc9YAfHcJc/chvQ/cVqnBjp/FlSKifzJeQGHtHRpnCxC9KMsANgfBpQF4xpT1UW
BotxuTTh6P/ih2egJgQF43iXZ5UWqw==
=ZVAE
-----END PGP SIGNATURE-----

--u373kyqiogp3jmtj--
