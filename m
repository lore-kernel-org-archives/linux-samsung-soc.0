Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744056;
	b=EYHcVhq9jKxsXZuJpGlYFsRVR5REkRUgPgUwDkucDhFpin4WV1rcpdAxorLTIqYcbe1F
	 ypMEPLgzY7XJOmguZAY6kgheRMbCqEhlB2Y/GjrSN8f1Le0SGS+tUzOZ5sdki6lJ5rycI
	 wZjeH0oPLNTtOOLqePX6Aosc4WXrouU2n347y5SF8Cmz91W+vZJddaLcLhaz1makEV2We
	 9LMrHp0MnPo35Uyo6kEH/F0RL839aMmk3eK803Ksmo0VqV+g0OcFKpLbD2wK8/QioVCey
	 CmGuisIdJim4hIY5lmBSylRoeEwM7U/qA1rGbYDmTly+InOwpdtTs7JBqxpfp1Lzmyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=/FFvcbrrNwFDplEoDpS8z7Aiq5ExO7OPIDP01VMz+Sw=;
	b=jkRcHC1U1mz2iBwMxCkDrFU9dtisF+KSeETq/TnJyJILZUot+RAOw+rKZ8hYGyDG1PZN
	 IOYJbDqTfi+ZH5DiUBpK/zD1llZGz3l2yba5PAP5kk7wl7CgxdHQ5p2RTH8uMXvxrQoP5
	 o6Te+jGoiOeRTbtFb5zqLYPwYjmc+OfEqCGOjY/w/RvLkv54QeyJMwNMuS7pWIoZoiYxT
	 VxXmVarxA3LiBM6QzQt16Eb3sjjpZ5D1NHFXkPjzHqS9fObYv/E89Aa+3QNfaRCcJnWEr
	 CuEhU4KQaaArHmqI/BnwsEYzT+Uqq1fGNKxEN41D1lfIWZmDQL9cI+N3oHnMO7Fh5FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tCHz9cjK;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D69C5606A68B
	for <linux-samsung-soc@vger.kernel.org>; Tue,  8 Dec 2026 15:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D69C5606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tCHz9cjK
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so39363265e9.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 08 Dec 2026 07:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796744054; x=1797348854; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/FFvcbrrNwFDplEoDpS8z7Aiq5ExO7OPIDP01VMz+Sw=;
        b=tCHz9cjKt76MOX8bLlk/mJDCukKAHXKtc4CLhbjISxtKE/H9A+MdeRzfl2Q0hdJLak
         ZaNcuoQsfFqIhwuA0+bkxMZSTjBKREQvR/NDU5tFaDBf1GiYmRhIBzSeIhk/BcHJvXOq
         N+hb4tLQFsVhFR6lT1KXnOgcSel3KFfJugCQrXi+AyhyO0Ldm1gFHhg00nzf7KO2fQf8
         Gnl0B2JJ492NOHmx4Gdodm+TtEHXd9PTOY8CzGY23dA1PM3S2H3PbYjwS7NIBYzlSl9u
         Kwd2n6u3zSgqaC2NN2oWfebK8ABs9G/1tlT1MtUpPWJYieAiJJB3QcldqncvdrWRpnRh
         fhXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744054; x=1797348854;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/FFvcbrrNwFDplEoDpS8z7Aiq5ExO7OPIDP01VMz+Sw=;
        b=DaRYYV6YcHs8C66ROVMMLdO9sAbnYoPNiyMijMmWBjYA58PHmvdtmyFanFS730gTqq
         2GAKwjUOhYAf6KqGKLJ1FndoUMzfGXF0CIN//7HMvqmWLn96SRa4RMda4x8hG6fv8lj2
         qF+TMSzToI7O7zaSxgoa1d5SWkh9ThsWnd893FyyxsMG/4EQ01moeSX33/G5Tdut6lSH
         ThxhJ/Ckl42hyGZhueXAodMCK88HhzLSYUmvYQ8qGGRzlNXtS0o1esf4oMxtvPBf5JEz
         j0gQI4jamB9LdyB7Wn6PqzSJHY0vtTiMkKLj4YmzpWoKmRv8fgAvOltNA6XzErDL2PZO
         WchQ==
X-Forwarded-Encrypted: i=1; AL+hErGm+SBlDr4QSv1EazWM52cCAJ1IGBUsAdVhbTFZWVCcQJ2uua2g9vQ8P2//GC1etkSVRf62Fy/IcNBLva+5rtAe4A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9fdx8BzH2oUDSsthth6fzdFAPfQusY/yXJJLkLkoLdF0VRfpVr
	QDKOlLNpM5nkOuxatRp2PhYrrdk+WM/KvMgJENAJBfzGSRZVENlzmaZSNeaSBB1MY9g=
X-Gm-Gg: AZFdTZcZiPeWxU/HMU6Ahu9BxZxVmjkDh//ZwhNR10YXh2GBtTUUyR96K7k7oQNXMHj
	O0HxgScIIFaoDDT3LVTsjHPyUbszKm0VLXxZ/mn+x45cnz0WSbbeMJlWJmz8Lz53a9O0vdF7q4S
	uZmzxEYcgr8LyMzOVG6SN3cHtw7c9wOb3kElZLxpoLOBduVJalCTrtEsehla8seS+dbQom4gR6p
	c1ENtOhfNDRQkINdHkOZ914EQRzPEespiDodPJEtvO3ma065H1C0u2vSn+SC616ML4UcJ3LwBeG
	Z+4y8ZxNw8xbns7k3mcHZWHOmHy2w7ICyx7SbXMlIarRX6jhjhl6JOnOnx+/h5suKp+vfYL42F5
	TPxL+jisui88lP0m/qQfyx+UHSTKkfpKc7KizpgmVszTofbxLfC/Tg/TJXIwsUCw4dCeses4GGv
	1jkImCjJbrErxL2b9Wen2oND4j4o2CMf56ZfgzBYsCLnedljC+Ct23xt6RgH+XwHvtxorD2abpW
	fl8jpfPpcZl1bwHp6vdj1+5+tc1HMXk5kuo1OvRdXFnv/XFWu4IE6KWfXlbZT+G2kZEng8vCu+v
	3vd16+o9NEiIPqjaYxqMU94FcXSdICeMOvUZABCgwt2pbne5hQMyo4E=
X-Received: by 2002:a05:600c:4f0f:b0:4bc:dc5:2d53 with SMTP id 5b1f17b1804b1-4bc0dc52dabmr18964355e9.13.1796744054211;
        Tue, 08 Dec 2026 07:34:14 -0800 (PST)
Received: from draszik.lan ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06ba19desm66819485e9.3.2026.12.08.07.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:34:13 -0800 (PST)
Message-ID: <757e94397b394e69b12c3e541fa9e3d47dcbe427.camel@linaro.org>
Subject: Re: [PATCH v3 5/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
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
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 08 Dec 2026 15:34:38 +0000
In-Reply-To: <DNEQHF7AJ4YJ.33UJRY0P7MJON@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
	 <20261207-b4-acpm-tmu-irq-storm-v3-5-cf7a288d17cb@linaro.org>
	 <DNEQHF7AJ4YJ.33UJRY0P7MJON@linaro.org>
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

Thanks for the review!

On Mon, 2026-12-07 at 19:05 +0000, Alexey Klimov wrote:
> On Mon Dec 7, 2026 at 4:53 PM GMT, Andr=C3=A9 Draszik wrote:
>=20

> > 2. All three GS101 CPU sensor groups consist of several probes (5, 2
> >    and 2). In 3315 logged ACPM_TMU_READ_TEMP replies,
>
> >    the firmware always returned the maximum across the group's probes,
>
> How did you find this information? Is it from ACPM spec?
> Just wondering.

I observed by dumping the raw 16-byte ACPM_TMU_READ_TEMP replies
on Pixel 6, not from a spec.

In struct acpm_tmu_rx (drivers/firmware/samsung/exynos-acpm-tmu.c),
byte 7 (rx.temp) is the reported zone temperature in =C2=B0C and
rx.data[0..6] (starting at byte 9) carry the individual probe
temperatures in =C2=B0C (as printed by the downstream driver's debug
trace in exynos_acpm_tmu_set_read_temp()).

Across 3315 unique replies logged on Pixel 6, the probes differed in
3220 of them and rx.temp matched max(rx.data[0..n-1]) in all 3315
(for example, on the 5-probe big cluster: rx.temp=3D76 with
rx.data[0..4]=3D[60, 70, 71, 74, 76]).

I will clarify this in the commit message for v4.

> > Both Cortex-X1 cores loaded for 8 s:
> >=20
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 step_wise=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 power_allocator
> > =C2=A0 before=C2=A0 22-37=C2=A0 99-100 =C2=B0C=C2=A0 1.14-1.18=C2=A0 31=
2-1471 83-84 =C2=B0C 0.51-0.69
> > =C2=A0 after=C2=A0=C2=A0 85-232 101-102 =C2=B0C 0.87-1.10=C2=A0 28=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 82-83 =C2=B0C 0.50-0.51
>=20
> This is confusing. The first column should show number of IRQs and commit
> title says "fix IRQ storm". The "after" line shows higher number of IRQs,
> so does it make situation worse than "IRQ storm"?
>=20
> Apart from that, it seems that "after" line has higher or the same
> temperatures and worse throughput. The 0.87 vs 1.18 and for
> the power_allocator it is 0.50 vs 0.69 -- quite huge loss of
> throughput.
> Therefore, the patch more bad things rather that "good" things?
> At least all of that is confusing, please clarify. Maybe there is some
> unclear trade-off somewhere.

Right, looking at that table in isolation is confusing, and for v4 I've
swapped the order of the two driver patches. Both governors behave
differently here:

- power_allocator: this patch stops the storm, dropping IRQs from
  312-1471 down to 28 in 8 s (IRQ-thread CPU time 112-695 ms -> 16 ms,
  kworker CPU time 82-304 ms -> 42-43 ms).

  These intermediate runs are on the un-tuned DT (250 ms polling, no
  sustainable-power), so power_allocator throttles the big cluster hard
  (851-984 MHz) whenever the zone crosses the 80 =C2=B0C switch-on trip.
  The 0.69 M iter/s "before" outlier happened because the 1471 falling
  interrupts kept unthrottling cpucl2 back to 2802 MHz immediately
  between 250 ms poll ticks (2.78 s at 2802 MHz in the 1471-IRQ run,
  1.37 s in the 312-IRQ run, vs 0.44-0.55 s once parked). With patch 2
  adding sustainable-power and 10 ms polling, power_allocator settles at
  4-6 IRQs and 1.03-1.14 M iter/s.

- step_wise: as Sashiko also pointed out, applying this patch *without*
  "add .get_trend()" genuinely regresses step_wise. With 250 ms polling
  and the default two-sample trend, stopping the sub-poll IRQ chatter
  removes the extra samples step_wise was accidentally relying on, so it
  overshoots into the 100 =C2=B0C slot-7 hot trip. There, the hardware-forc=
ed
  BIT(8) interrupts fire (85-232 in 8 s) and hardware throttling cuts
  throughput from 1.14-1.18 to 0.87-1.10 M iter/s.

Putting the v3 split measurements (patches 4, 5 and 7 from the same
250 ms boot) alongside the v3 cover letter's "patches 1-7" row shows
the full picture (columns are TMU interrupts, peak big-cluster
temperature and busy-loop throughput in M iter/s):

Both Cortex-X1 cores loaded for 8 s:

                step_wise                    power_allocator
  patch 4       22-37  99-100 =C2=B0C  1.14-1.18  312-1471 83-84 =C2=B0C 0.=
51-0.69
  + patch 5     85-232 101-102 =C2=B0C 0.87-1.10  28       82-83 =C2=B0C 0.=
50-0.51
  + patch 7     4-6    98-100 =C2=B0C  1.03-1.06  28       83-85 =C2=B0C 0.=
46-0.49
  patches 1-7*  3-4    93-95 =C2=B0C   1.08-1.18  4-6      89-91 =C2=B0C 1.=
03-1.14

All eight cores loaded for 60 s, step_wise:

  patch 4       (not collected in that run; see baseline aborts below)
  + patch 5     3700-4450 104-105 =C2=B0C 0.64-0.66
  + patch 7     9-95      100-101 =C2=B0C 0.72-0.77
  patches 1-7*  5         91-93 =C2=B0C   0.70-0.79

* Ranges from the v3 cover letter tables (next-20261123, 10 ms polling
  and sustainable-power). On next-20261202 the full v3 series gave:
  - dual-X1 8 s: 3 / 93-94 =C2=B0C / 1.13-1.19 (step_wise) and
                 4-5 / 91 =C2=B0C / 1.02-1.03 (power_allocator)
  - all-core 60 s: 5 / 92 =C2=B0C / 0.81 (step_wise) and
                   5 / 91 =C2=B0C / 0.76 (power_allocator)

In v4 I will reorder "thermal/drivers/samsung: acpm-tmu: add
.get_trend()" before "fix IRQ storm" and mark it Cc: stable as well,
so neither bisection nor a stable backport hits that step_wise
regression, and refresh the single-boot before/after tables in the new
patch order.

> > All eight cores loaded for 60 s under step_wise,
> > after: 3700-4450 interrupts, 104-105 =C2=B0C, 0.64-0.66 M iter/s.
>=20
> And "before"?

In the earlier baseline boots on the stock 105 =C2=B0C critical trip the
tests can not run to completion because of overheating / emergency
reboot. To avoid that, they abort at 101-102 =C2=B0C (after ~20 seconds
at most):

  boot 1  3372  101 =C2=B0C  0.82  (21.5 s)
          69    101 =C2=B0C  0.94  (0.32 s warm retry)
  boot 2  2030  101 =C2=B0C  0.87  (14.0 s)
          147   102 =C2=B0C  0.87  (0.55 s warm retry)

I will collect the full 60 s "before" cell on the 115 =C2=B0C critical trip
for v4 and include it alongside the reordered patch tables.

Best regards,
Andr=C3=A9
