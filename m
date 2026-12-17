Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475499;
	b=ofPC0undHKWguN4ONcaFSDDtKrYl4KO9e6egtbO7Ur/6pVJaPLE6t6Kd1nH/A2GjCg2X
	 f2dwidNZPmfOt75H8zX9eNYAnu/iu1hsYfp9n7Y87icp1gCvW3guJmRgINehRAeeulIMe
	 bJlYD5Rk/xYTMuajDL3kqP2H+K2YzwyyAqxrvdeUC3D+854PSITEUx4rWSgMDsWKh9eYf
	 NwEX6y4JFn2ZDNeoeBY+/MDseF2pTiAcDUHPQ1xHx3Q+15UTke7tDsIcJxl/TvTrON06d
	 2SKthORlZiTm09jpSm+LC8qoNQP3N9zPL696F2Olec37JtYCrxJ9K9o4gDiBcjgLWOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=u/Qa5GpHJGl32psSelKjdnB8DMYDUQIbzLRwYGdBH4s=;
	b=a6g2DarRGB64BNXgMUCfsQc2rjM/LTfHnpo5sdcCitEOFVRTytFoOhx352Tk5ei3yF/N
	 wi+aCT/mtbLUwTSYLwZnbypgRhM5JQ+ewhImezLsN3lPWKV/VXU6n6Ssr8j+LQlCcDPoA
	 lC0VOCZF3HFpgv8HUcVqgHNQ5KiGbv7I7nb7H8/nS1vjSU7SdDLjK6rpPBT9Pd37sP5br
	 IjNRCFJdnBsi93oSHNjbxd/8fouxNM2X/Gi1D3rS/aKV/il8UWqbnVgOK7NWdR7v6A/o+
	 IDBOzGgN9Jr+q6TEG87HbteLP2uNAWmRwIlgsKKGaWwgl9a4Chfm56AH2fbxroaZdcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kH77UFqp;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8322C606A320
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 02:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8322C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kH77UFqp
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso1853635e9.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 18:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475498; x=1798080298; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u/Qa5GpHJGl32psSelKjdnB8DMYDUQIbzLRwYGdBH4s=;
        b=kH77UFqpHA+qyhG2TcT7XOnm7CfJB67kG5kV+yfl3VYcRsIvyteID87u2JejSLVdY+
         Q3cUSP8XOpXclcuuuzEj7mQy/QkG9AVMaidTXhDZlOEdyzGxBom7epVAPQMWcMS4zg0A
         3UBM5FZXh1kdurfrNF3wQ2O67ReH5EmsA2UT+4D4TA8j4dnuaNqQkTu6zuchX93rccMy
         44ZpP/1MDV6FuLoLj30SGfDjgiDso9EPwJeEms5wmiv+0cGNGYpgDYgiWK9NQiG5G7hi
         dgEODoEdI9W9yZowcZisj260mY/hA+R5v8/0fMYjtltU15ZekmOteKSfo8NGkT39ltz8
         acgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475498; x=1798080298;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u/Qa5GpHJGl32psSelKjdnB8DMYDUQIbzLRwYGdBH4s=;
        b=vc03/bWvAERw+g3cJzqp5Z/VKFpTSa05bMRtpc6XsK7yOYIrVCTINdLhmHQ/BfRIr5
         weyf1MWnEdP2NuQ+PF4iUQeia9wJiGC1BVWrP4XHJ7Bhu7X/AhiEaTkeN6afYa2XrdeE
         LAVxL8KL1ZuvO134LiFz5jhQqAvbMbSyie9n5/bGyzWdoPAF4UVu3FP5ck9npWCeo/MQ
         pqF6Xrv//UIWA2HsZSKdGPJ5TS83QuPyASaPQXnVENFigytEqmyuZNSPNd1CFKqqyEuX
         7Pt1Dg6fPClRLIT6FGysCmp1y45CuOAk8/46fzvt5vt69nF7mibFUj/tsQLo4cArYDHN
         hGOg==
X-Forwarded-Encrypted: i=1; AL+hErH5HM1Bvg296MzqaDbBTEE/a5EOq7R+p/T43rg9lOQtzc9KlCa5RqpcB5QwBkrHLcEeKkEsukiSeh/xm8p1j+4aPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGoAZPolgTPptACBmfiVjiFM1vFOh3YZZDC30YAche9K34VTurB
	UQ/giOzZv0ioqiYSakYhlLlGwBgmuQ8X+yMOxh4o6qxTW+4oE9H4DF3Q
X-Gm-Gg: AZFdTZdwAOeHKOYc78s3tIjpNgq8nhnndncCYmvWrMsq1x4rvQx5jD0fWK8YN07rau5
	+ea0AADkaFB7c3nCGZXthU0uwROp9NU9zDwwKt6xEsPgGHt53H76dEh5QXD8ShJdwEjU932dAcs
	8IPuZNWNEtldF8octpEYtXET2zWauHEOO7ubin5h64cX+IE/pHRN4p+Yj3KDiwX0TNa3RvAJJQ8
	0gFlcBXvT9T+J2FhcdC7/1f+QOe+b/kB57Gclws/NiOLbRT+saPRjCPz1kOEf4d1o9A4++tFO08
	kpfUnjLu+EylgSoUMJod+961I9Urp41nmKYJlcGAw7DLjSP7+rTghu2F7me4BefvHUXbtLEO3HI
	GjHkkCIzWTbt/295IE/h14ixzX10MOVWYcgy9JVR0POKVJzE5tnDGR3zBLL802t01z3hwQl/yFt
	P0uJCLLAeKkBQ/Jlu8Ss+NjtEYXXxTSAf01ofXQVTzIUlvLYB0Mw/V2BS7isctLQ1TXq+j9u9fN
	B/O93jEmi09Ncx2UF0VBurSpE4aaWdD2y7cIEwHJh1ZXj/3fhfMe6FUYgQr72unhmqZ8ySoYxD1
	f5TRC711La4jB7TcoD+9e6QT3zXidZNn2mJK+rZX9rYo+1r3GylymRAluZ7nrEcHEgfuPGyRhrf
	UbpTxco8QEEEl/J2/7sZMFXiL9wbSaO1eAYPRP8pcVT3ZbdH4diclqJaZU+zEjta+1YgKhtg=
X-Received: by 2002:a05:600c:46cc:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bd9e139c9amr6810865e9.33.1797475497836;
        Wed, 16 Dec 2026 18:44:57 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9281374esm46556505e9.0.2026.12.16.18.44.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:44:57 -0800 (PST)
Message-ID: <3ba843337e865b11718f41720c48bf9010569c44.camel@gmail.com>
Subject: Re: [PATCH v2 2/3] watchdog: s3c2410_wdt: Add Exynos7885 support
From: David Virag <virag.david003@gmail.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>, Wim Van Sebroeck	
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Krzysztof
 Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim
 Akhtar	 <alim.akhtar@samsung.com>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Umer
 Uddin <umer.uddin@mentallysanemainliners.org>,
 linux-watchdog@vger.kernel.org, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	linux-samsung-soc@vger.kernel.org
Date: Thu, 17 Dec 2026 03:44:56 +0100
In-Reply-To: <20261214211201.1020786-6-pmenzel@molgen.mpg.de>
References: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
	 <20261214211201.1020786-6-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-14 at 22:11 +0100, Paul Menzel wrote:
> The Exynos7885 has two watchdogs, WDT_CLUSTER0 at 0x10050000 and
> WDT_CLUSTER1 at 0x10060000. Both are controlled through the same PMU
> registers as on Exynos7 (DISABLE_WDT 0x408, MASK_WDT_RESET 0x40c,
> RST_STAT 0x404), with bit 23 for cluster 0 and bit 24 for cluster 1.
> Select the variant with samsung,cluster-index, as on Exynos850.
>=20
> Samsung=E2=80=99s vendor kernel for the Galaxy Tab A 10.1 (2019) uses onl=
y
> the
> cluster 1 watchdog, through its "samsung,exynos8-wdt" variant (mask
> and
> reset status bit 24), and that kernel=E2=80=99s log on the SM-T510 shows =
it:
>=20
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10060000.watchdog: DISABLE_WDT reg val:=C2=
=A0 ffffffff,
> MASK_WDT_RESET reg val: ffffffff
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10060000.watchdog: DISABLE_WDT reg val:=C2=
=A0 feffffff,
> MASK_WDT_RESET reg val: feffffff
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10060000.watchdog: Mask_wdt_reset set fals=
e done,
> mask =3D 0
>=20
> The cluster 0 watchdog runs from reset (WTCON 0x8021) with its reset
> masked by bit 23; clearing that bit and letting it expire resets the
> SoC with RST_STAT 0x00800000.
>=20
> Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510) with
> both watchdogs enabled and `s3c2410_wdt.tmr_atboot=3D1
> s3c2410_wdt.tmr_margin=3D60`: both probe,
>=20
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10050000.watchdog: watchdog active, reset =
enabled,
> irq disabled
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10060000.watchdog: watchdog active, reset =
enabled,
> irq disabled
>=20
> and DISABLE_WDT and MASK_WDT_RESET then read 0xfe7fffff. Closing one
> of them without the magic character, while the other is still petted,
> resets the SoC 60 s later; in the next boot, RST_STAT reads
> 0x00800000
> for cluster 0 and 0x01000000 for cluster 1, against 0x20000000 after
> a
> software reset.
>=20
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>

Tested-by: David Virag <virag.david003@gmail.com>

Tested on jackpotlte (Samsung Galaxy A8 (2018)/SM-A530F) with both
watchdogs enabled in DTS, both with soft_noboot=3D0 and soft_noboot=3D1.

Best regards,
David
