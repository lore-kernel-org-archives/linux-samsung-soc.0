Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602192;
	b=KXv4THOjYkEGIph255WL9uiBwlWUBwWofeSBY3QK/JsKTnsvs69DEdoWw2GFns8SoeFz
	 EVaM5nv1twJbYVUtiw9CibGIrXB5D6gRhVehz6FJqkB/HqfUxpGSH3aQb2uPBLYDotKci
	 E1MAEurUs0kMHekJz/10dkkQ6LhlyxCiSbj4uWJdLIgIotTCzGs1ClUmygthF8pYNsIQU
	 XZCf3QZMzLU9OL9hftSmLvYHcKtzbo8mLvuiIkANAwjoZFkX125aEdyS05HE+J1bQiVkF
	 jDwuzvItcaDz/TfhKBflpCbTxVaPpW4cG0MJVTiEBRqfZO54OLnNW95HsP6WmVEXF1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=/UXkZPhh3icCSvBJdZ6M7TpYiarZmDPJfkbz+cQdQpM=;
	b=RSE59Fx1pYfU3GLaJILBjHz97f91RJuiEHvho2UEXg53u0a8cTBgELwuyu78FE6Fy7pE
	 GS0PBUPBpN8fSC0TffReotUD/Xn+DeIeEQbJrBvbRmTsqKkHbarz1uQeIlzi1OwTXN7c1
	 2OrIicCycRYm9O1MIb6gMKdw7O7qq4dMJjgKHMzHfpbxSuJaX39i5bIGLsgsMxIpRVnhx
	 QvoFfGv9uG9kbS7TnsvRKG/VKI4JjtD83ECdY4B4I4pND3YkhHBXhjv3cB27N3yKqhy/I
	 sL+yoaBpyZAtXLc/QM6mIj4WSlMNWOIXj0+X2PiolMusMuawZ3yRIkzuwVoWLkX/QFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NDgI+iWh;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14899606A32F
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 13:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14899606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NDgI+iWh
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so16369035e9.2
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 05:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797602190; x=1798206990; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/UXkZPhh3icCSvBJdZ6M7TpYiarZmDPJfkbz+cQdQpM=;
        b=NDgI+iWhlIVcf9fu/vfFiDHN2v00UxvKD5TvDUKctqBuDOoL1hZKdKa5GJR4mrtvFf
         nxvvBI5JUlpsVsaDJ4EMSjQE8lXX5wW06RsFqJyR0Gr1Qx1M7I1r4GVhhX2h8KGWNr3X
         hhpsBJR0B8hUQr+4C9Di7WgsFKp10iTWAOKnXlSzlfCKfqC9LEZQ82+M45zYEy84TqZO
         fker3gk0t5554WtjF7mYiIbqzTmpBgnOpxsw7XhvyiekJGDDBftNouVSPpm11pijP8hv
         uOUEoyCsPmu+4lkSzFvGrjGQMLq17ZWvfVqMeg8gFyn0MtjHeYH7/GG9rH7AFGEIKSDw
         KYjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602190; x=1798206990;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/UXkZPhh3icCSvBJdZ6M7TpYiarZmDPJfkbz+cQdQpM=;
        b=2s702jDkpRFLmUfeDoyUYUvqdIGpynQOV971ocuoXoQG38Rz78plo1XjivErJdH6nQ
         FIDqQ0lBbtOqFnbn1mq9NEISaF6UDrQR9+htulcJdpVYQnJVhRwD9vAJbNySWAwZH2RQ
         KiIQ8j6rrgdwwDGNzM/BT6dRRvtoqSizuQzDy5dM8Hy51DWr35smP1y329CM+OMPp0jO
         g2RY7zotdDm4du0QvxpJSzSy985YH4zs53eDrYVno0i4MdlsLnk7SQr8ZE49bIBszH6p
         OYlwlrKvOfWqhMunuMGEo2f2cylQbN9fd9h5VvNYDIrw8yPzTMSS3yuOf6ZKB1FuZ2mM
         xv5w==
X-Forwarded-Encrypted: i=1; AL+hErE4woAkvtEBtXsSTeZKX77KIf7KXLEcIOUNvNOLR4KJIdoduAtgAIUSb8VJoF/Jm7sgOgaM35xmSfDYzJfHHF75Cw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGkkm9uC+PmxVL9+GTHjH9uNVf/71Ub2dJI44rV9StE6vOIvt+H
	2YOo2y6PYEhJDJG2IcW+VWyA5xUKzdS5y7QAinH0E+WhsxsjRzrsId2gDd2o3z9coQE=
X-Gm-Gg: AZFdTZf6KSsdxP1NWaGx/am1ygUraXTHGLY+DhRMnidZJhUSpK76UYMfrAbqtgjyqZl
	1yjvzw6o4Cil5skdXMwWh6/tDeShw4t9wm0SitJgigp29SQbSks/k7rD/l12g0QO3piZLl+TyMk
	6VK5SFXEODvLsp5pjQHXiHfPWFJJMcxzbM3Sra+iXoEJDGp/DgZP6Caq7wLqTORSOIk1DA5j0qt
	s8jdrPBSbRCwafNXXNiY7NUdh+6DTy6GYgx8QI1J88xf1OEhAjsrfdMZcWDUQ78yrFehGeQtiki
	98fb60rmYZab1tC9sIK5DQtdNGoMXcjt4ksaLK8R8BhxyLm7k19IBVgVMbUdAXJGlbgwT3hGsVR
	KWTtQsA4ERk1mLqhv+5cwm7I3m1wfp8VnKtf/7xDJd8yvepAR1wgy9+zZM1SFJQd5PmTlTFoR5I
	6EXxylG6aqIP7TeDfFSCWwA63Omf3aVC/GWIpcEOnHt53IxGQbm0+YdJqLAmis296jNClis6ms6
	5tXlG24jqZWOw6unby64Gh5dWQEEHURnf+9ibvoB4wa/vbncASGgkaOZKCvpji2k0HmjBpXrWcD
	JbSvxoBne/myH9hVVijtw61YTkBMjGmcALMEf+tK+Hfh5z/lNSVxzVFm2x4e1zqaubavXuAfpCr
	c
X-Received: by 2002:a05:600c:3e19:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bd9e0f7d1dmr85957255e9.33.1797602190416;
        Fri, 18 Dec 2026 05:56:30 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm252567785e9.5.2026.12.18.05.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:56:30 -0800 (PST)
Message-ID: <0d7109ec56bbbdf465c28b032f89f11e22de96a3.camel@linaro.org>
Subject: Re: [PATCH v4 6/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski	
 <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar	
 <alim.akhtar@samsung.com>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki"	 <rafael@kernel.org>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Zhang Rui	 <rui.zhang@intel.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Alexey Klimov	 <alexey.klimov@linaro.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, Juan Yescas
	 <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
Date: Fri, 18 Dec 2026 13:57:09 +0000
In-Reply-To: <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
	 <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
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

Hi Tudor,

On Fri, 2026-12-18 at 11:38 +0200, Tudor Ambarus wrote:
> > Arm FALL[0] only if low >=3D 0 and the zone is not polled
> > (next.unpolled =3D !thermal_zone_is_polled(tz)). Store fall_low inside
> > struct acpm_tmu_hw_state (-INT_MAX while parked) so the rollback path i=
n
> > acpm_tmu_update_thresholds() keeps it synchronized with the programmed
> > hysteresis. Keep FALL[0] parked otherwise, which leaves behaviour under
> > load unchanged.
>
> With the rollback gone (see my reply to the previous patch), I'd
> update sensor->hw from next even when an IPC fails. The core has
> already recorded the new window by then, and the IRQ filter should
> compare against it: otherwise a failed set_interrupt_enable() after
> FALL[0] was armed leaves fall_low at -INT_MAX in the cache, and the
> cooling that FALL[0] then reports gets dropped.

Good point.

I'll update rise_high, fall_low, and unpolled unconditionally under
sensor->lock in acpm_tmu_update_thresholds() for v5.

> > - Earlier next-20261202 draft with counters added: 5 of 5 cool-downs
> >   restored the window 1 K below FALL[0], and user-space thresholds gave
> >   12-16 TMU interrupts/s while the zone stayed at 44-46 =C2=B0C (1079 o=
f
> >   1090 were dropped FALL[0]), each costing one READ_TEMP.
>
> Correctness beats silence :). It's probably acceptable. An alternative
> is to have a driver "soft poll". While unpolled with low >=3D 0, a delaye=
d
> worker calls thermal_zone_device_update() every P ms instead of arming
> FALL[0]. Do you think it is worth it?

I think keeping FALL[0] armed in this series is the better default:

- with a fixed soft poll, the TMU wakes every P ms for the entire time an
  unpolled zone has low >=3D 0 even when temperatures are far from low
  (on oriole, 250 ms polling keeps the TMU runtime-active ~25-40% of the
   time due to the 100 ms autosuspend delay and cost ~24 mA in earlier
   tests, while FALL[0] stays completely silent, resulting in 1 IRQ / 10 s,
   99% suspended, when no cooler probe is hovering right at low).

If hovering on user-space thresholds turns out to matter in practice, a
follow-up patch could temporarily back off FALL[0] to slow polling only
while a burst of dropped FALL[0] interrupts is actually happening,
leaving the quiet case interrupt-driven.

I'd like to keep patch 7 simple with FALL[0] armed for v5.

Cheers,
Andre'

