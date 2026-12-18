Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601834;
	b=y4TXz3hOdU5tn0z/AacZYa8m+HkBwgJzlwu8pPgDbT78K62cRGthvSDGPM2vvsLjcflC
	 aIeIuYqjVWPJSDfcJgfw5RVJeRHcNx33gUx7Jrf8NX7qRy7HDBliCp5yNAqtSXSu9Y4nf
	 d28Rd22j9YbzhpM/RjLbnbDtt/ewxSppQwcLe0Mr7UwR5zF5xe9vmwuzYG/aHh2lf2V6A
	 fxDWIzXQuXCFTp7xYX4Itzuke+7qT/Ssq4XiXbFGvkoiJufAMVvmw+C5KRJdo7/Cdq3hp
	 S/0ZfZxnr70DAcPZ2B2vdRbrZKgh2Xn3B/P0oGP7J1a57TX3iG2bQG7G1JLwbmIFy2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=GXOFDsI2+Vw1Vw99qwVOdi3WOjKSPGKXPs4Q40alYXI=;
	b=TnJRLq5hdzfnVkiWQOXQty6nJuxqzRkXTaWFC7rIVwK+kLGEUKuMuwn8yd8j1XPwNYQC
	 Nsm0M6KRGLlfaRojoi0WH1qBrjJoXjTnHQsHYjPVTDpGjWxUxkwMQ8ewMDeN3jcrlh1ep
	 qghBEiG/CYb33Jn/jMTm4GB/zNO2oCUbeUg+qj+tcYX+ZxXott8NlsSInh8mgdWzZyQq8
	 2jZAtIfw4z6byjSCwz1SAWmwJm4nnbqemWW8RHnwuR199gwHr+HojpyZvMukofB2/u/iN
	 vPQhjEJbvnIpWartzWhiaqNX5uVOrBhqquLqAnPhH3i3eVPHNDhyYZ84997WGgWRLTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="pImH08J/";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E6A606A32E
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 13:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E6A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pImH08J/
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso5880335e9.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 05:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797601832; x=1798206632; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GXOFDsI2+Vw1Vw99qwVOdi3WOjKSPGKXPs4Q40alYXI=;
        b=pImH08J/Ralo8gxH6vPEQ68hbFhodGuo2HBs7/12zU3UbcrlEE+N6DhfeH8+ud1DUV
         sU6+O7jYtizEMctyMNtkHw+cPIe/uewcbmdtfxCv2qWh7Dq3zfm8MVMPSaoDM2mGxhX/
         NVMMEMK72SsllxzBneLk9L5BaqLuo+wqkPt+QZmMNu9Hmg6HxHlusfepeLsLOe0y9UD/
         xoTUrPszyy0E85xEIn2RWuE5YgJ1Un54mnZpD3DEmcQ/6OEQA+krU8qI6PTJnUazMaGr
         WM+LnHxdw7XEav0x0FFX29beC5tmzZkPOcD5qR7aY+3wKJ3GvCDZV8h+BFPT8+Yx2yDs
         ZkSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601832; x=1798206632;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GXOFDsI2+Vw1Vw99qwVOdi3WOjKSPGKXPs4Q40alYXI=;
        b=2v6SQBNmhxeyqQonacnBKuKH25KGswjYY4yRl56FUDLV3muVnU547mU0ejKANVzGhE
         VbBsCWO0VDhbpHzbc5EeQqsosQIye49uGK1P5YqhxvzReZ77QYwaCy5hQ1t354NvWnOn
         dD8GNnRErmP3+IDdHiqzmYPzkMgVXfAYaYzwR2C5uyswO1hVUvbHvIixQJVFZ34N3anT
         X8w+8Q8329WdIHRVfkahlWEQIlYSy2yVL+dx5ZollZ3UqQFg8HS4j+PdhJ6zz++50cp1
         vpTDRigNqwYo+Ws/BEAcjFaSxZjY7budXRNK/HkuU2gkl4Y9SiWqeSMpuQr//BBJanho
         4bGw==
X-Forwarded-Encrypted: i=1; AL+hErEjKPmzhE768hn/s+A4UmWf3V0qpaN5RmWZO+j23wXhRPhXo1KJwAd4zZ7h01j9JsvKRwyObalUoIteOiGrL7SPPA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFlxpNLMTSjwnG9/LaTzdXQri6ImWCP7pIswdGN5NXD9N8VdWc1
	xC4YygFT/XbGQ8b0fLvEs3uDoM0jvHcmpFq3IVIQgK9TIschXHV3I4WfFUBt66KKCwk=
X-Gm-Gg: AZFdTZdr/cKP52zcYXYWfcfaoC1guzt8zJ83zTfYfMcVYA4gCObo2B18nEnyQ4RqRaa
	y1LHp0hIbW7HN2rqX89p8l8E0lo2z1Rn8u7X+28OSQg6JCPvH1qhT/Ls0Q7PcqFoFUNKepJ963i
	UALC/oy+u4C749f520ndRo79fe9mUBEgxJ/XD4Yq41SKUTtOZSSkNTP97sFu8vFbZTa4hxZt9mo
	gjlx+kO3U00GplW91YeENSnxr5fLRVNulMiRKCX3okNKkPjRf5/l7CH9m6yhFytQQZvka4ZbROs
	Vtf+M0vZaZGbdDbMW/cOR1mHYyFCXa9DYa0Z3xd+sTOScDy6mtv4sOXh+E32JcJvVPfwdrSsQIS
	ywK5Dhipe7UH6cNKvxUMNXBe42c8IBDFrOeD440LmpQQKaJDwG3gYIVcblxtdE3cZ5WMi7IJUzl
	Lnp0k8r+f87smrcVevGHaF5+e3MCUa4nzDHv86DQKr1li+qTLr2wioEhf/vnkZN2fOdTQbU7LVY
	ykLv343RxAo8FsKeF5cMFnJeucQK/xBmoT8b61fwBk46MfdzXwaABZjivyNg6DKZW54youbSksZ
	WpbCqioOjZdnG/9c9+6jmtBvQfJlh7cVJ1YlJRZVIyvZvNl0ngRHOHg=
X-Received: by 2002:a05:600c:3acf:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bd9e0f34d1mr99346185e9.4.1797601832121;
        Fri, 18 Dec 2026 05:50:32 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm35400465e9.3.2026.12.18.05.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:50:31 -0800 (PST)
Message-ID: <f02c6bef3409ced5335d356a43060c38de054c4e.camel@linaro.org>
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
Date: Fri, 18 Dec 2026 13:51:12 +0000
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

Thanks for the review!

On Fri, 2026-12-18 at 09:47 +0200, Tudor Ambarus wrote:
> > probes colder than ~10 =C2=B0C is untested). Give slot 7 the hot trip's
> > hysteresis, and unused slots 0 K so their falling comparators do not
> > wrap to the highest code. The thermal core has no callback for a
> > changed hysteresis, so a new hysteresis of the hot trip takes effect
> > the next time the thresholds are programmed.
>
> The hysteresis of DT trips is read-only in sysfs (thermal_of only sets
> THERMAL_TRIP_FLAG_RW_TEMP), so the last sentence doesn't apply here and
> could go.

Right, good catch =E2=80=94 I'll drop that sentence for v5.

> Nit: FALL7 ends up at hot - hyst, the only falling comparator
> inside the operating range. That's harmless today (INTEN bit 7 is clear,
> and pending doesn't latch for disabled sources), but parking it like
> slot 0 (hysteresis[7] =3D threshold[7]) would make every slot follow the
> same rule, and would matter if bit 7 is ever set for THERM_TRIP.

I tested this suggestion (hysteresis[7] =3D thresholds[7]) on Pixel 6:
- lowering the big cluster hot trip to 58 =C2=B0C (triggering hardware thro=
ttling)
- while checking throughput while cooling back to 48-50 =C2=B0C
to make sure hardware throttle release doesn't depend on FALL[7].

Throughput recovered identically to the 5 K hysteresis case, so parking slo=
t 7
is indeed safe and also simplifies the hot-trip lookup.

I'll include that in v5.

> > RISE[0] enabled. If any threshold, hysteresis or interrupt-enable IPC
> > fails, roll back via acpm_tmu_restore_hw_state() (clearing INTEN first
>
> I wouldn't do the rollback:
> 1/ thermal_zone_set_trips returns void, the core does it at best effort.
> There's no other driver doing a rollback.
> 2/ the core has already recorded the new window when .set_trips() fails,
> so rolling back to the old one doesn't match the core either. If a
> recovery is needed then it is better suited in the thermal core.
> 3/ firmware IPC failures are exceptional, I doubt retrying would fix
> anything.
> 4/ it is unrelated to the storm, the threshold/inten path was already
> partial on IPC failure before this series
>
> I'd drop the rollback, has_hw_state, the INTEN-first ordering and the
> threshold/hysteresis copies, and keep the v3 error handling

OK. Dropping the rollback has the allows dropping ~130 lines of code and
also makes patches 6 and 7 easier to follow.

I'll switch back to the v3 error handling for v5.

Cheers,
Andre'
