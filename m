Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840585;
	b=HVU4xlASCd88/BOfsSX8GgXRBDKxSzzEXWxIyJTl0UKCaiITZmN/SLeL1ftuSSA9czGs
	 GK/g0rZNTl5Bj+usubyvHe96H+ZYjFQSC0UtSBhYHa/7swBA1frzfInFluB9M3Jb6RVfH
	 UFE36I1lf/NqP8SfptdyqPpQ8UpB12r5ptu/VDXOfvLlflVxnBZI2KyI+tPDzT2n9SoQ/
	 swl8v/P8TGqYmGHuAaYbW0sQg4tM/Y9mG/pGxpvHqGfMNpH2j3apeVEOCejJxNMvAR4CK
	 1aGUyZ7E4W0NbvKRj2dqbreVvfUpF2sg/qHbmT/+buaIvDJsJV7BfFBh+i1eqjC3E+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=irUNxJjUvg3/U+6ZrEOYaYmtlpkF3rd6C4AElq5v8pE=;
	b=pHjXmsiamwIjLKJRU9HWSi92pm4MAB1tqWH3k8IRdwt6dzAl8HJZPMq7p6n82TbHuVDG
	 j3j7c+Tzvm0V2fHfntvcq+f1MrMNqI+ccTAYhUAMPjMSfsDrbnge4mnAh2BfQ4l9Ms9+c
	 ao6KDRG+ntNk/UlXH4Y+9zFTC4ATvAzspVVbwUqIETGZS/NXuDRNNyawI5vQtM0yWfUyz
	 6MzjWW3CV8fr5IGiBqgpWM/Z/zmX91iT+ahf+ADgY39eWk0xaRGs//TV23Q99zLHGBPAt
	 VfhjdIeq+0yuJS34DKJO68Zwavgb2QDeuPp5wRHfBvpwaQN9w0cIsegiSKues40Y9lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lkeSPrUO;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA48606A33A
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 08:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DA48606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lkeSPrUO
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso619965f8f.0
        for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 00:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840583; x=1798445383; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=irUNxJjUvg3/U+6ZrEOYaYmtlpkF3rd6C4AElq5v8pE=;
        b=lkeSPrUONcqhzYVyy4hXYhgzYZ5tMEsf/xSkNZVqwDRhP4cdsbRnEA5o46MfKscTcR
         T8JWphv86R1eNPm4PaUX+22+mBDCLUUXHduNZzEqmQitSQzr80DJ129RwzjpEyv3TiST
         vL1XIpT6vGEmT5+0LTdz7BOVeqzlgD/gRzyE62836mp4KMgAsedgGrR66lgaZtLpafVn
         vzkDr5WhN/JzICIDAEhHQGeENanzBUcnNrfK2OGvnIw+WQZsw4r93aTUQiKLHyG8DoSA
         OOhuWt3M8VLmbFx4xn0ta34U8533bZnyTP5ryg2iz/vQvLFDIC4ya0psrDXaiX6xp364
         5t6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840583; x=1798445383;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=irUNxJjUvg3/U+6ZrEOYaYmtlpkF3rd6C4AElq5v8pE=;
        b=Zx3JgkAxrR6/HiaS0dFLZIyUuvbfxIe3CTr2wXmoSkbJCxKuu+bYXZ09sz9jETtG4s
         LOZkdYuD8u5A9dbOZBZKWg/duftrWy7qh6vJ4WEfWy83lXrmoT8UoFgQStQNPqjNWTVY
         PsuVh2clrExGEZHn3ZQIvl/X87Blneu/4fI5yxvlAJ8wwHFCz8bP/aZsTWsT9BPZEUUb
         IpReOuPUoJz+ZpUw4Uc6BVaSqE/pl5t+OwT7+NLTinEoDrOKe3nKF1Rg5artdqN9HszF
         nvF9NQOPxyY3r2ySED+KHQa/YW5CToon1j5Uyt7IXGOFqBeHf8zXvnC9Lur7Ou066Xha
         PO2Q==
X-Forwarded-Encrypted: i=1; AL+hErFphWzxhoB5xvf+Waj7ojyiqwR8fu/sKRH6in8h17zOZhHJwKQxE52DBl5MEZgi/DJL2ZjvU7QleTLxnYLD4i9oqw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEMHmiHG1pio8tgzXWtW7r58WOAoHkmxw0y8x8UNMNP2zCx2qWe
	izVbdUNg0T8eCUgo7L43AhfrbCByiSYLEm3LKCH2GJtpZ+Y897W19oc9AXWC2uRzYCw=
X-Gm-Gg: AZFdTZch8nKxUdSh3EbMO3rkrYBgFUpTA0RqR9g/TkPLy20cIcXRFXChnIFyxWOxBc8
	Q1a/ZBwM2+fRKLKomy6cvRc+P5ttrz9tWxmJfYNVBK+y1jNZj2wRh1qNAKFueEjc9acxzqs/MLf
	XiUSjndzCDCvb98UEmfwAioeBfzmAdzdm7T8toEAtfiGnO3nDWZirqA/SCiknneiC9bZ/x5kSdd
	JJgr8EcvsyVg5L5axMECbuuPgHNkbs5mq7YbHhDfJW4jQbAfnTRYWItoVLr8wDSn2fcYS+R5V7C
	psBQWk/dGwpXFo9qqXXPheQm/n2I9flnwwMnPDKCMiXFOzjYJ4ZSeEY3wbgBqBS0wV4vu7zdqLB
	e07bfhO69E3d0/EAhzcc50tkNtiI2ZyJ+GHwvj/mL2a2oHur4g5HlZKnc39Pb+JpqQyuHYaI1GH
	QYQwh/bqHnrwWkpWoN/csrYvR6K/fzrqeuCk3Kbib3D0vWTCJvKXhjEsW3HKbSFL/cc2D0veiwp
	kQdvhLOWe6afYmyngxVCzOXdfiJC2lCoSBOkV8zwBNPbgZm6cbr+/uJy2rpnZTPbjtlKU5fa6vM
	RMOhGX2KH5rrDXZxyQhPUyt+vHFST0dMnKF79VSO/bkYDfL7Z80RS5sVS6EpWZ0xvQA5PwUaLNM
	7HWKI6mg0Q1Buig7dNX6ezh5SXkpNWTSTtAPqyA==
X-Received: by 2002:a5d:5f01:0:b0:49d:78ad:a2ec with SMTP id ffacd0b85a97d-4eef5a465cfmr9110453f8f.25.1797840583629;
        Mon, 21 Dec 2026 00:09:43 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm15477990f8f.33.2026.12.21.00.09.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:09:42 -0800 (PST)
Date: Mon, 21 Dec 2026 09:09:41 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: jiangtianyou189@gmail.com
Cc: cw00.choi@samsung.com, sre@kernel.org, krzk@kernel.org, lee@kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v2 2/2] power: supply: max77843: Report wired charger
 state
Message-ID: <ayjeb1LdtSLx_-5I@monoceros>
References: <20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com>
 <20261220-power-supply-max77843-charger-v2-2-d84ae3806cad@gmail.com>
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
	protocol="application/pgp-signature"; boundary="du2je3b3p2ehabv6"
Content-Disposition: inline
In-Reply-To: <20261220-power-supply-max77843-charger-v2-2-d84ae3806cad@gmail.com>


--du2je3b3p2ehabv6
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/2] power: supply: max77843: Report wired charger
 state
MIME-Version: 1.0

On Sun, Dec 20, 2026 at 02:54:23PM +0000, Jiang Tianyou via B4 Relay wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> is good enough to give you of_device_id
without all the build dependencies that <linux/mod_devicetable.h> gives
you. So please drop the latter.

Best regards
Uwe

--du2je3b3p2ehabv6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3sEACgkQj4D7WH0S
/k6JUgf9GeaHqwChZEE8Owo8X1ecLFBqbxajS8sTbEOyPv+qSO0l5LpjpL6+RqtI
IUKqb4ajgpHcu6v1rtdG2I2RLO4zl4RrUFsFrqJ340+uxsf5sBwxC6ndCLnAosBm
GI8avrQOf3Ja4B0mEc9mzEoJ5vCzPxyS2iFbUZRS8kYd2gbFtz9imrnAPpy20KaP
/Jj2nS7ogbZyS/8pK0EoZa9Ax6eWHjXR7dQz1EMgyVpBZSwMBSXcrwkdTe2rX7MQ
vdtRln2oWku8GPxO5SzNIx89+QxxGjidcmjD9uhWKtXsg6GihmZ4OvYOPkXC0w85
+COdBw+iezveTTyID85w6TWL8BOWIA==
=uDV6
-----END PGP SIGNATURE-----

--du2je3b3p2ehabv6--
