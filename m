Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840658;
	b=iWEvJlCcnU/rBzdCNHvl69vBPl48sRkiDa7oMqxYBCNIyVtnyIbTA4IGIYbnPKWHWeov
	 AAGrWBbWL5b7x+Jip0F+ex/3qCCFBr8vjKQHAY+QV2TCd5xfMb0vmst0iluXQBcMJAZ9z
	 j8HTKOV0QaRiREqiMjcN9uynNU0MhMdECja9W+q7khdX/L68atwcslYVROJgjf/nNhwLk
	 SgxNp96Vv3SKL9GEiLKgYdSyHZ7OiuwYZK8vs8U+YGbPbgGyUGyabpy0TO3vQUdbZYQMD
	 xhCfmG7DszQzdOh2ZnCIxupk2jWEuR3I5CSHq6r3im3JNjA4ItOWNrgKuQSVOxIQvtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aX4dxmtk5ChjeH+fyGn7NZbcQSCJLyFA4U9WpOYLw0I=;
	b=M9whktWY8E85Db4AdoFxpIGIiXquWJtArMcu3+uuKj5jI1o5K/5Ef/6zr2DYKehBNDS8
	 4VrjtuL3bulHPbi8WGBS7vDOOXsI0dlxc63u8tmahwjzajbEj76WyHU3IGufu4thP2SaY
	 bubvgc6xynjkdgvb8ZWmnU9QZ2P1ys9AeWunNTVg5O8Vp8h0t8bTuomsu7G9TOCoyDua+
	 of8REN9NT0/iNjct+Fmin7ms4i6yGxMGweS0mqCYwZnGwDXYFmVEGMpsZKz6zVTLGoY/u
	 1sSTnE8bTuMVqR5cjQQM8XYpJV81I99Z4AwY8nIEOolYDZQKotUsXgYp9PaLegKvdSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gf4RGJAv;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09255606A33E
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 08:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09255606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gf4RGJAv
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1787443f8f.1
        for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 00:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840656; x=1798445456; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aX4dxmtk5ChjeH+fyGn7NZbcQSCJLyFA4U9WpOYLw0I=;
        b=gf4RGJAv9C9NRXssSaNSLr8BtT0fVgcbzhDXNJ76FIZYR5N22f2F7QZBL+MiOAFQyZ
         TExdqOHiaIn3udSto8SXO44T1KSf44fNVOUpRnpctMZVVsfnXceOtQbn2H6TxV8E9fin
         d89/eA7+bSuQBj1jPs8QORCP2KZM7pNJ+RYkdcmvJshq8Uzzu7DdHmu255gLay/zpXbZ
         63LukmkhKG8le+7b08cc73rHRQV6w1c/uW7aTXPe3ln1qZjr11ni5pUFgVQuBISLlJvd
         0P+AykEogl8cPzxKniWY65hgWAbBUevxycLKHveRF55IG1H5a9f6GL8Xm4m3ann/x4yF
         Qhbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840656; x=1798445456;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aX4dxmtk5ChjeH+fyGn7NZbcQSCJLyFA4U9WpOYLw0I=;
        b=AUUso/EPIwgjqRSHWTPX0x7ky3rC6P3PwTibCclxq4cXN5qXqBYQEC7UDdZv8j+320
         8N4N3nd/R+wzQhke4LMz/ZTmO2ouhzKcZE+FVTwgYumWlpis4zgxQXGExtqqHz8M0pnm
         v6haf7NizUt7an3FG3qkyBDbLGus4YfnAULK9/0nRPEKRWaMkg+3fYKHi4gNySlXIa/0
         FEuIxrM7Rk2/kYxgELq/L+PExajmwfOZEUze7ZO9GDRDpcRDO5SZu5ndFpo/z49Mi46/
         /uP70KmQGg9ZLsaH3v1bHkJkYUtLoRxnBdmSh5Ks4yRifw1Fx7cwiDs+zSSvegjg1Xxd
         Nx2w==
X-Forwarded-Encrypted: i=1; AL+hErH8b5XjGWc8rdubf3EN3qdOX1YbxxUE9FqCm6N9AKDfMQJQhYW/0VnmDKrDeubBk2fAe8YfA0H1nrreURX3+u/B/w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHEdQA+ED4ofAubVYE11S1utlSUKNNe2xngSQjQzRAuuldeOlYs
	kP43pKSnQWud118F12jFi0ZH+JyHky+72kg5GYgzKGWUhykjzIv501c4Ese+UdGiAkg=
X-Gm-Gg: AZFdTZfnQuLtU8D35iVXSt9rGoRMemgxWq9murdDwrDIowtYGk4lNQnOMaqfOUf+Dgw
	zDKs/waab5yPhn3d5sigkiJGeS26wkNvQZBT7i/1n5+D2BXjvxYLgwIiSGlt/Ohpw6fAc4cGvo4
	g2ljwOUoy+BWdOPst3OqM/SphZFc586QYRQgky/NK3AyVXrF4haUFnj6maXbPQkMIUgDgrgx+le
	woC+8eCH9EkzcF7wOGlJ2mh7hHBRfnfVa1VnlhOm237etBng05G9IQ8u/AOMM822+yNtfXJEeb9
	K0nF+UIrGOqv2vrkaTuTI9u+L3pU0mwGrEaPBZXKvP4P4XnIpHI01Ob6ldxJCu1FrXQ2tcsBzCr
	730nclz3DLpykSgnm75hoB+xKqDlQvr3/mKu0dZh9hxab4CbZNBwdzUimW+/e5OrAuUmMLAdkut
	G+XlcULIVwlHgGsccwzUaZg3onh12w2QiWbXI6/9qcaUSkc2RyNMXkEeeDqZKuqmWuIwAp26Mwu
	z0hjpRC/sjMaPEaLBZpbZtgi4TfrI69aYlVXZn/ygXy+zIZgMFkhjy/VB2gVQ4vcDcAM0B+DrHG
	XokI5V2wrvdsjUkzbz2SWjZXuG2S2N5tuqIW9Gf/VbrGu6SIOmYbxh+RwBaxQWann51aGQwpfIT
	F3HYFH+Upngc++sTi7tH3AfoGggSRlodqaRHbX3AgSw9pxF37ib58+ZVhGrs=
X-Received: by 2002:adf:e011:0:10b0:4ee:6878:e2de with SMTP id ffacd0b85a97d-4eef349f648mr7277556f8f.5.1797840656115;
        Mon, 21 Dec 2026 00:10:56 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm15887079f8f.17.2026.12.21.00.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:10:55 -0800 (PST)
Date: Mon, 21 Dec 2026 09:10:53 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: lgirdwood@gmail.com, krzk+dt@kernel.org, lee@kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, broonie@kernel.org, 
	andre.draszik@linaro.org, linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] regulator: Add support for Samsung S2MPB02
Message-ID: <ayjeziTgMdfidFoG@monoceros>
References: <20261220-regulator-s2mpb02-v2-0-cc370e902cb4@gmail.com>
 <20261220-regulator-s2mpb02-v2-2-cc370e902cb4@gmail.com>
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
	protocol="application/pgp-signature"; boundary="72ochaaup7okub2b"
Content-Disposition: inline
In-Reply-To: <20261220-regulator-s2mpb02-v2-2-cc370e902cb4@gmail.com>


--72ochaaup7okub2b
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/2] regulator: Add support for Samsung S2MPB02
MIME-Version: 1.0

Hello,

On Sun, Dec 20, 2026 at 02:54:31PM +0000, Jiang Tianyou wrote:
> +#include <linux/i2c.h>
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> is good enough to give you of_device_id and i2c_device_id
without all the build dependencies that <linux/mod_devicetable.h> gives
you. So please drop the latter.

Best regards
Uwe


--72ochaaup7okub2b
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3wgACgkQj4D7WH0S
/k4aUQf+ICjWrqWIP4hbv/a6QwIUcWGbgfhlyWc9YjfFSI/zuN/7xc/obX8cJADQ
kOiHfrJBgstYpsotZC51rGjMPKyTi4XYozs/czO9sHVpVIPni6LxhQmQE9oA8v/4
gyiSgsI6QWGjaTSmK88/E/pavoZx0qGXp9vfmO6EofYcKNcmiG8Z3+b00cJQ1eva
dI7+lMb1jIQhajEBPpADdKyd9sNmSIY5JQj7vxgJ/6FQIHZuFgRJK9tWp8W6Cmus
909rewUmuBzMy9tVrmcAGPOpV8X796DVL6Jhdl5295EuapqLHywOhHmlOwyEe3Th
nblb0b49tMO+k/jWkjiq3dWYNrhuGg==
=wj7/
-----END PGP SIGNATURE-----

--72ochaaup7okub2b--
