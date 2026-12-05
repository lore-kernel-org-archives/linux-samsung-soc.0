Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796494947;
	b=k4yGGKm2oqfp8/yi6kT11dIzN/CQ3m2V2AKkF6Tm1JduAswVOjIDAfZSlfLWBuXrij0T
	 weaQ2o1W0zQMkTqIw8B3aJjZBhfpkpaQXttzeimBDzkP4g2LrxxxK9AX5GMXejPGDryuP
	 MVvUtw78JMWhpJlsRnL6rowCbUKVBn34TrXdyhU4zgf8wNTNKUeyKUjhfxvBOi6rDGaIq
	 /8KaAG7KVgQTOSVBZiGdxv7iMDeE2Ljta44tC3e/aSBRmkaJA4l/j7Hs48RgucnRSR1ho
	 i3ULUnaD1oyEWVSYerBPblfv1F2xNnwkNJvC9YIdzE8q21DodllYHdmtszrQgH4KNzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796494947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=h9y6l48fKtPsHFTyejizBARoECFW0lkgLj+N6QWy49Y=;
	b=gop9qq+pTfB1m+vLIzSRu1gyOgAsfHujz3531IPnENlg7/++JOiAAXtkosa8GrvwaJHb
	 1KUmQ3+zaBHIGvKb5EcuS1ViadGVfhaxD/ZqFjW8dzrNrGhOvmW/Hpbh8u5304ll6Wnu2
	 Rlc37piJ3uJym5Wh5E0ZzEpnGRLHGo2S5ZM+KRL2oeH9nn+rVTbztH17gBpxiNfWIi4tt
	 0292nSRQ6phrGRVNbABYA0grEH2UNfKlh6sbifGKGwwGElBZzRMIiGpaBCmdd7K+aRgot
	 Y7x5VPfCEvy2g+XvCBjIp2/2rusje0MFULMTtjEYB5WCcNPxdjYHm0mUcDpzRFCXQww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSoipZuL;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61231606A31F
	for <linux-samsung-soc@vger.kernel.org>; Sat,  5 Dec 2026 18:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61231606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSoipZuL
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1675154f8f.0
        for <linux-samsung-soc@vger.kernel.org>; Sat, 05 Dec 2026 10:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796494946; x=1797099746; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=h9y6l48fKtPsHFTyejizBARoECFW0lkgLj+N6QWy49Y=;
        b=sSoipZuLPcg+1T6fstzCG7Q91OvU8UK6CCd6O3Q2l1W0mK1n1NvQ1Od1r+NmF5XlIj
         KGB20KeqGF+V7oJWtyafN9+uxy+7DA8hHz7wIH3lm6bJ7ZOrS8SK+rfn/w1PuudhKIpS
         UY+UvLmWJxkHbXLqK5Xx4yzUObjh4g/OEPHwTmxHesPSH7TMNfX6QZjhHEDo4juiS8LV
         StlMDcwC8eZ2Q/ax2qkw3/gFb/T+P91hJxeP/uhJDoYC6E1k692ItrRY/+WQFcTIpKsL
         dpTBUvzDbgF4VxGoBdddLxWziIHLM0hwEV1XS6ChC68EJF0zwSU/JgNG4xky9rYyVnWm
         XfXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796494946; x=1797099746;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h9y6l48fKtPsHFTyejizBARoECFW0lkgLj+N6QWy49Y=;
        b=LvYdtpoJfHAWyz6uw6HacBjRAW3kewgN61Xfi1vcQ9VWvhU39HXoUkivSKfv456l43
         jAV35qplVZ2qZbWNzjFirAUtp/Un/kycloDNtMR82d4l6xwsNRUC8tDojmtzR1FtL+PY
         KgNibuVbAqHhgPjpK2m+0lq60rWdw/NWTvU/j1ExcJTnV603I7kOGyds2op3v+6HSh5e
         pnM/nHGPH31lVfdbOOzv7LqWwgjrIO2QuB4Pp+dEJcl1z+VkI1VUsUu+qLz+zZQWDNLm
         iFylETmm998CcQeAnjCmULx903hHMorMAwZ8eXW89IQNkpwOD+2ugOy7JLWOHV7h7c4H
         0Fyw==
X-Forwarded-Encrypted: i=1; AL+hErGLlXjaPxl5HhSJ/cXsNmiLO8VbgSqCVAyTmJMy6au6DKYxSEx/S/92rA5KKEdw/weuuWVtgbdN2RmjHOnO6OlWKg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEG/Irz/xanGIbRAIlR7nlfV8CL3kjtxgVBuicFXZOA6h6pgs6M
	aAyMfFFJpMiYHwE9JKTFmlPFztHTRv19dJXIiYoMGz6meEbWLDz6ZZaB
X-Gm-Gg: AZFdTZctXLs6KZJdjulvARezRTVnOzw++A02uiD1HKeZEYROHl8cTbHFKqkq/cs+0/l
	gLlkXRS+X25sYaeqhMG9TT18qX/W4wxRkHh/6OHZJJyxVhz9tj6kCfO51qrABhElj8OIEosDk/S
	sG8WQMLxMhb+rCSQuOwe14Rq1GhaADplV/C2MKAsRyZLNOQNKqy25gpdr0gQowgrq1JruGbR7pR
	KtmnFFyEoVskoWh7kLBBypCL3H0iOP/Qgnh0jbZoHRUB8G/yCJHrp92y8xltuzyOJy1gZ9Ujv+q
	UNSWcCzezTdzhhulbcqsqQcnicfN2V+17vGOyZzDAz69crp0qyMYWGy2RQZQ7J8iepb3HIEgW8I
	3TRQu77pPGMcCXF2okbNdHc1qT3/cG5hN4uC8eHxPIyuVmr0dqnpLoiyUuLx/AOwv1mPiDiw4H4
	q/x3B+R0aTAXLK8tAfRK4ZvF6Gs7zJo+wgGjC5OXKVHjyiMZzgKNdyxWSH2e5Dkmdjf5bmieOXr
	hzRk7aTiiaND7uK7WDlOnS6Yo1JuT9Ve6PzqngzGTcDEKKvLNferalxsJYVMAyHpZZMN4rhJ0T3
	yk/6gvHBuEIgqz5haiOdwgdRpbrUYeBbJ2CU2zbY4XMZUqshW9/DjAIz6GrNCu+Z8QK4axtZi8Z
	+yERVnvhtIqh2Im9FWeA4JVqx6vo4
X-Received: by 2002:a05:6000:2413:b0:498:a72d:c097 with SMTP id ffacd0b85a97d-4d1e8cc3678mr12311633f8f.19.1796494945617;
        Sat, 05 Dec 2026 10:22:25 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm12082405f8f.34.2026.12.05.10.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:22:25 -0800 (PST)
Message-ID: <bdc6ed3c39f191be3c9a53dac54d3cc258cfcb0f.camel@gmail.com>
Subject: Re: [PATCH 0/3] Add the Exynos7885 watchdog
From: David Virag <virag.david003@gmail.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>, Wim Van Sebroeck
	 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Peter Griffin
 <peter.griffin@linaro.org>, Alim Akhtar	 <alim.akhtar@samsung.com>, Umer
 Uddin <umer.uddin@mentallysanemainliners.org>, 
	linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Date: Sat, 05 Dec 2026 19:22:24 +0100
In-Reply-To: <c8862d7bcf900f7fe10a2b7ce41db083e22d251f.camel@gmail.com>
References: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
	 <c8862d7bcf900f7fe10a2b7ce41db083e22d251f.camel@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-05 at 17:44 +0100, David Virag wrote:
> On Fri, 2026-12-04 at 18:48 +0100, Paul Menzel wrote:
> > The Exynos7885 has the usual Samsung watchdog at 0x10060000,
> > controlled
> > through the PMU like on Exynos7, but with bit 24 in DISABLE_WDT,
> > MASK_WDT_RESET and RST_STAT. Add the compatible, the driver variant
> > and
> > the SoC node (disabled).
> >=20
> > The values come from Samsung=E2=80=99s kernel source for the SM-T510 (L=
inux
> > 4.4) [1]: the samsung,exynos8-wdt variant of s3c2410_wdt.c, which
> > the
> > SoC uses, with mask and reset status bit 24 [2], and the watchdog
> > node
> > of the SoC device tree [3].
> >=20
> > Patches 1 and 2 are for the watchdog tree, patch 3 for the Samsung
> > SoC
> > tree.
> >=20
> > Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510) with
> > a
> > board device tree that enables the node (not upstream yet =E2=80=93 it =
is
> > meant
> > to share a dtsi with the SM-T515, exynos7885-gta3xllte): the timer
> > runs
> > and is petted through /dev/watchdog, an unexpected close resets the
> > SoC
> > after the 60 s margin, and RST_STAT bit 24 shows the watchdog reset
> > in
> > the next boot. dt_binding_check, and dtbs_check of the Exynos7885
> > boards with the node enabled, report nothing.
> >=20
> > I found no other work on this watchdog on the lists.
> >=20
> > Claude Code (claude-opus-5-5) helped with this series: it looked up
> > the
> > values in Samsung=E2=80=99s kernel source and device tree for the SM-T5=
10,
> > wrote the changes and commit messages, ran the checks, and ran the
> > tests
> > on the tablet. Each patch carries a note saying so.
> >=20
> > [1]:
> > https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/tree/00e4b9=
481434f9b0b644925a9bb2feaf3940219d
> > [2]:
> > https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9=
481434f9b0b644925a9bb2feaf3940219d/drivers/watchdog/s3c2410_wdt.c#L181-L200
> > [3]:
> > https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9=
481434f9b0b644925a9bb2feaf3940219d/arch/arm64/boot/dts/exynos/dtbo/exynos78=
85.dts#L1976-L1984
> >=20
> > Paul Menzel (3):
> > =C2=A0 dt-bindings: watchdog: samsung-wdt: Add Exynos7885 compatible
> > =C2=A0 watchdog: s3c2410_wdt: Add Exynos7885 support
> > =C2=A0 arm64: dts: exynos: exynos7885: Add the watchdog
> >=20
> > =C2=A0.../devicetree/bindings/watchdog/samsung-wdt.yaml=C2=A0=C2=A0=C2=
=A0 |=C2=A0 4 +++-
> > =C2=A0arch/arm64/boot/dts/exynos/exynos7885.dtsi=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 11
> > +++++++++++
> > =C2=A0drivers/watchdog/s3c2410_wdt.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 | 12
> > ++++++++++++
> > =C2=A03 files changed, 26 insertions(+), 1 deletion(-)
> >=20
> >=20
> > base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
>=20
> For the whole set:
>=20
> Exynos7885 has two watchdogs. The other one is present at 0x10050000
> like on the Exynos850. The IRQ I haven't tested but I suspect it to
> be
> 232. As for the PMU registers, I currently have no information.
>=20
> This is the reason I haven't submitted WDT patches so far, as the
> other
> WDT is kind of undocumented currently.
>=20
> If information on this gets discovered, then at least the DT bindings
> will probably be wrong, as samsung,cluster-index will be needed.

Update: From manual testing on jackpotlte, I can confirm that the IRQ
is 232, and the PMU registers are the same, but use bit 23 for the
other WDT (both rst_stat_bt and mask_bit). The other WDT is perfectly
functional.

Best regards,
David
