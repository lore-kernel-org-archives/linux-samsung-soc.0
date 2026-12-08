Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744506;
	b=VKrkWBpHxqJjtVBoM5ti0NwKYLLkXIjMzWzjN/mgLpQpwYPSsaF6SYeA4TjlPKPixrqF
	 9fa18CSC9yIp+O7CskD4S+8651evjbNIc6LMnnRqeJnPdi2xkKoSIHzcSG1cEI2o7i9Vi
	 n/Sy5VS5aaYRE8TWK/ye+EnrYFA4M7sqhs2edG1lHJ9ppWBiuBt65Oxh8torFUcQ5jwT+
	 iihpvCQyhLVW78QvOrMql6+8haLqtOz4ixLxLkkyViBN5FbCyOvwMW3vJTIjxedIhMsVg
	 kE7a0fSmFy7oLqk/TTUMz4tVSrPfFVj2uQWodOY99SipqlQfx5vJE1dwPKPGaNtcgjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=/kD5ISNQKG5lJRFW6suyuroKbEXxaKY6g/48mR/33MA=;
	b=YFOPlgXbc4x4bp68k+r5AvDeceDUR3/aKWoCu2pgPiJRReVILEL92DyS7gh+0sbpHm36
	 dYdFv5UtcCKpmVStHO6SpPSVghMlxh+7ubqqusZnqIKJohJKUcjXes2oil3U3f7ZBf8dL
	 1h4/oEnUcurlK+OeHXQaTBBR4o+zX3OKkm9twzVA+qwPuyYv8LUeJziRTSlIh/xu8eOwK
	 DSIlQ8sxH8JgNmUvz/xpK77x244p4iFUoqpnRGf7lr+L2FM4ycejgn7pgdI3IIXRakYet
	 pghHcrAHlby8Dx/sRotXL3HsUM2RXPm0E6nHVhujOemgbaWIi+EGfnWnjpjUi+vYwtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ocyosH71;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036B0606A330
	for <linux-samsung-soc@vger.kernel.org>; Tue,  8 Dec 2026 15:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 036B0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ocyosH71
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso39748335e9.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 08 Dec 2026 07:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796744504; x=1797349304; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/kD5ISNQKG5lJRFW6suyuroKbEXxaKY6g/48mR/33MA=;
        b=ocyosH71sy8CQ7x3LusX1bj8134nLTI2vgSGPOc3rTnolcWQ2ZgD+HmTM22cfdvJEU
         c4kxaj4A6SDmfuT5g8zbb9SJG6WhlihoTUE1H50Vi96MI7IVqv/wuPsAKOd9gPROQmu3
         5LZqPjOufDxGMV49OBBeXjDR85bhYO2SZpVKj93BleuV8i6mDtf6STxQ5Mn0W6tYVsDR
         YYuqYXT+087xBQ1HA8URkPbzrINNtQ1vWY4JJS3yCQxbroPyyOHB2Fy6JIwgRV6396k8
         Kpt5sZrMnDw5aF122Nt6IBE8XCx44L4gdMrhy4gwRTGPXTkUy9QHklm9NlRNV0ofSSYj
         x6Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744504; x=1797349304;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/kD5ISNQKG5lJRFW6suyuroKbEXxaKY6g/48mR/33MA=;
        b=k+a8kpaZQNVy5LVjKIY2WNOZfLj2fuNL5RqJe4xr17/LVVg62WB27PAIsfMHONFK/O
         S4CrTFplgy6rbx+pVxBN1mUSHuKOwqsXpRQejcpQDP6q/p0e0fW44TfD7OmrtiKSX2Pr
         2bwzGUNHGXHzFDmHdZEm7wuNBFE6GnHID033IpYCF4UcfY3CS2oQZhGod3km2ZtKWB7Q
         atXHINCJy1Q7w3+yJlOi4K8ZCtrSJWJKdE6kCtKc7eOtCsrBVBCvKQ+2WgFjFxa9ewsM
         rC0KQfocYMvLYOeiE4DctWclbBgacGPf5maU/aamQ5wvd2FplRduVay5UeyKFToHnIpw
         lbSA==
X-Forwarded-Encrypted: i=1; AL+hErEdC8+Fcue4YGaNTKWbla3R6vtF5oYJRj5wrR5swodhyAKgRXZjLR4dzIWs/TCBKDV+82EdtTY2GcpLRSLAJUxlgA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+gzzKhx6qqegVIhSFQw3ktUEOlWx3UfQueo0UoEM7o5UGj7aM8
	gQryhJeirce+kqrclCOydPQr3IxTdIsRr40puGnmWaROfxTa38Eng24sT8vQjYLFZbU=
X-Gm-Gg: AZFdTZcxfgSNTphdoNM6C5t++Gf8bXQVUuHGUvgVWLd+K2Ntmi3lxg46QLND9eSpCcr
	ecdjSq2mbDc5DcY+rAi7D4graWu47lzY6VP5UJu3PrJbOcHbJctILjBOYMFh+/BFzQAlLx3yPab
	SJttwY5ZFmypMe8WCR6uQhfXy9/P9ni9vMOYv3c3twjc4iaBCSmo4laZgH5KjW8nI2WEtV9W5GY
	bm9AITdYtS9WQwsIOvinqemhmqkm2krXDoYECVypsDY94OlhAL2wpapMBNG6zcvt8dGuC+AzPgP
	MmVLvf/GsaUTcIsd4ppFFc2EcGOFGhVrmhYkYpdyMz9DLd/3ZfTjsONzwQvIZpB22FEFhUA8Sgv
	/+6MVTHh9G4EkJIiZv1lujl/4z3e+Z1Yx9bXnyJgdqLwq3nVwGR5ov+FM0CkZkRatzf3b6m9zXB
	/A6MWB25PUxmrskpZIeFsPda8lb8XwAqnlsw/13nLdBIWxC2YTl/w87xCd2vRJVztWLmhMaCe1+
	E11a5wvyBBTLrT+LU2jrWldcO7RDLxVz7x6AiTepk+r7sQA6n9Satn1jb1M1FfNaCgjNlFseosz
	uBWq4Sn93qCIHK3+hCbL4z5ygIiqYyb9mMc=
X-Received: by 2002:a05:600c:3104:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bbeb8c8fcamr310064285e9.12.1796744504379;
        Tue, 08 Dec 2026 07:41:44 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c12652sm83922165e9.5.2026.12.08.07.41.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:41:44 -0800 (PST)
Message-ID: <3b188c335f8bfbd68d6861de0d661a72bf001876.camel@linaro.org>
Subject: Re: [PATCH v3 7/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Alexey Klimov <alexey.klimov@linaro.org>, Tudor Ambarus	
 <tudor.ambarus@linaro.org>, Krzysztof Kozlowski <krzk@kernel.org>, Peter
 Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Daniel Lezcano	 <daniel.lezcano@kernel.org>, Zhang Rui
 <rui.zhang@intel.com>, Lukasz Luba	 <lukasz.luba@arm.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 15:42:09 +0000
In-Reply-To: <DNEPBYTHMCUT.1MHINXXD4EL0M@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
	 <20261207-b4-acpm-tmu-irq-storm-v3-7-cf7a288d17cb@linaro.org>
	 <DNEPBYTHMCUT.1MHINXXD4EL0M@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Alexey,

On Mon, 2026-12-07 at 18:11 +0000, Alexey Klimov wrote:
> On Mon Dec 7, 2026 at 4:53 PM GMT, Andr=C3=A9 Draszik wrote:
>=20
> So, the advantage of adding this implementation of ->get_trend() is
> the lower temperatures, lesser number of irqs while maintaining the
> same or better throughput (except for power_allocator case),
> right?

Yes, exactly.

> This should be added to commit description clearly.

Agree.

For power_allocator specifically, it does not call get_tz_trend() at
all (drivers/thermal/gov_step_wise.c is the only caller in the kernel),
so the 0.50-0.51 vs 0.46-0.49 M iter/s difference is just run-to-run
variance on the un-tuned 250 ms DT. I will state the benefits and that
point more explicitly in the v4 commit message (and move this patch
ahead of "fix IRQ storm" with Cc: stable so neither bisection nor
stable sees the step_wise regression).

> 1. Why THERMAL_TREND_STABLE is not used? Is it because you want to push
> the temp down below trip temperature explicitly?

That was an oversight. Looking at the logs, I can see that without
THERMAL_TREND_STABLE, step_wise can never hold an intermediate cooling
state right at the trip temperature and steps cur_state by +/-1 on every
poll. In the v3 KASAN+lockdep trace with polling-delay-passive =3D <10>:

  load / zone          cdev_update / updates
  dual-X1 8 s, cl2     483 / 495 (98%)
  all-core 60 s, cl2   3414 / 3417 (99.9%)
  all-core 60 s, cl1   25 / 3438

(In the corresponding non-debug 60 s all-core run, 22 of 57 hot samples
read exactly 90 =C2=B0C.)

In v4, acpm_tmu_get_trend() will return THERMAL_TREND_STABLE when
sensor->temp =3D=3D trip->temperature (and RAISING if >, and DROPPING if <)=
.

> 2. Example. If in physical reality the previous temperature is 82 C
> (let's say two second ago), the sensor->temp read one second ago contains
> 81 C and trip temperature is 80 C, then this func will write
> THERMAL_TREND_RAISING, however in reality it very much could be
> THERMAL_TREND_DROPPING.
> Why THERMAL_TREND_RAISING is used for such case?

Because of what step_wise does with the trend in
gov_step_wise.c:get_target_state() while a trip is active
(throttle =3D=3D true):

- THERMAL_TREND_RAISING  -> cur_state + 1 (more throttling)
- THERMAL_TREND_STABLE   -> keep cur_state unchanged
- THERMAL_TREND_DROPPING -> cur_state - 1 (less throttling)

In your example (82 -> 81 =C2=B0C, trip at 80 =C2=B0C), reporting DROPPING =
tells
step_wise to reduce cooling even though the zone is still above the
trip.

On GS101 cluster temperatures jump by 15 K or more between reads,
and hardware throttling at the 100 =C2=B0C hot trip temporarily dips
the reading by a few degrees (say 102 -> 101 =C2=B0C). With the core's
default two-sample delta, every small dip above the 90 =C2=B0C passive trip
triggers cur_state - 1 and raises the CPU frequency again, and a flat
reading (e.g. 99 -> 99 =C2=B0C) holds the current state unchanged instead o=
f
bringing the temperature back down.

Comparing sensor->temp against trip->temperature steers the zone toward
the trip setpoint instead: raise cooling while above it, hold when equal
(in v4), and step down when inside the hysteresis band below it. This is
similar to ACPI thermal's .get_trend() with tc1=3D0, tc2>0 in
drivers/acpi/thermal.c and downstream gs_tmu_v2.c's gs_get_trend() when
its vendor PI controller is off.

> 3. FWIW, if you have base addr of TMU block, you can try to find register=
s,
> if they are present, for direct reads, that track so-called PAST
> temperatures. Their names might be P(0~15)_PAST_TEMP0_1 and so on.
> You can get up to 15 previous temperatures. I am afraid that some dancing
> with calibration and trim data might be needed to get meaningful data out
> of that.
>=20
> Is it worth to use them for getting the trend?
> Or maybe ACPM has a call for this?

There is no ACPM IPC call for a trend or temperature history.

The downstream exynos_acpm_tmu.h protocol defines INIT, READ_TEMP,
AP_SUSPEND, CP_CALL, AP_RESUME, THRESHOLD, INTEN, TMU_CONTROL,
IRQ_CLEAR, EMUL_TEMP, HYSTERESIS, REG_READ and REG_WRITE.

The PAST_TEMP1_0..15_14 registers exist in the downstream gs_tmu.h
header, but gs_tmu_v2.c never reads them for temperature or trend (the
only two references are offset bounds checks in its debug register
read/write module parameters).

As you say, using raw PAST_TEMP codes would also need per-probe
calibration/trim conversion from firmware. More importantly, even an
accurate multi-sample slope has the same control issue under step_wise
as the two-sample delta above: once the zone is hovering or dipping
while still above the trip temperature, a derivative-based trend tells
step_wise to hold or unthrottle too early.

Cheers,
Andr=C3=A9
