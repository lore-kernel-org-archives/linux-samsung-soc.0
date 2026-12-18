Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580046;
	b=kZqRz8KDq0lZFMi8zFBDBmMptly6ETlpfTDRlMAg507cv+2Atlwkb5cQpfBcgTZoLMTA
	 tPsKDGcWv1jFZ4xG04yFAHtW0Q59LHBCB5rlKu/j6e9uwBM9EHd6lTZ6fImUz6L9V42XF
	 Mf+UnwZwvg9s2b680L2UrA8u/w13Q8aEDlP5ghPjzKPxKZtEh8BXm717FqfFsw7tgpShn
	 23Mz30mtBSH6SBec9QvanrdaloCrgpZ6dLh8v9kZFQKD3y19vS7fDV7oMyGSbhoq3WDRp
	 qUD7UvsOWLIQUTyuaHtx9YM0LS5nqqqY2dM4kClodNenTauaM/Or5MVROgVhGM2VaQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BI5QetyV0G0rgMFne1EdSRfotPfA05LnhSF8v0ksRKo=;
	b=hy5QrlDiPhvkf/8IJrqrnKnhorht1wB5Z6fVGJQDCjz6B66ApKmpBjn97T2ZZ/8XKrML
	 rT0zF1YW+J2ivtCy6N+SCay7ZVMjje+Sbtos0lCsjGvz25aj9j8NAk4X9nLbKX3ayVYsa
	 kojCtrSOMYHJ7/DJP5C9+E1B9PvODo+3hs08iTdd3NpVTNbH2RdkWWBsDiaH8R1a7SOF2
	 78eEkIxqge6oM/4IoNF/nog421t9b/kE5Q6AVq/+weeTVhoVzvLn+1RWAdKD4rLu51Y1A
	 En6l09BK4QEPij1NdzJoCZk8nH0yh04O23IbvemwvW4QW3oDpq9r478m53okstRl0Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=I7kOeggY;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B9E606A331
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 07:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B9E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=I7kOeggY
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1033410f8f.2
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 23:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797580044; x=1798184844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BI5QetyV0G0rgMFne1EdSRfotPfA05LnhSF8v0ksRKo=;
        b=I7kOeggYonS2vaIJJol4jAuMbu/a1XXKdKpnRKpfkjerCg6gwEHKREW1QTbbRa+IzP
         rQt2rgPN4nGnqYuoNWtXnuXCfVmLztgC1k5Mdzmxg/rQFhtWErDkiV/vAr9hKIaqx6YV
         I5TJY+wfm5MqOQs146XPyEB4lCwxlzt3q1fv8g/bsO1l87voHqleWOuj9rdW4w4v8Rtd
         /5eAeM/gxLvn4uvMpGwAB5kJ7FaQj4aB7bafaPkK7ECwmMbZy4cm76GwkqqhvFw6yQF9
         OJV3UeDZmXkf+8VyMkwTyta6Zv38RLv2jgtgjno7ygmq4xWwbQQsQYL5Xc6V8iLl0rOz
         6+pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580044; x=1798184844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BI5QetyV0G0rgMFne1EdSRfotPfA05LnhSF8v0ksRKo=;
        b=TPep9iuYCt1dHxmkB1RgmOzuAKwOpXgSBDsP03MAQ/pJe7fgwCWKuIVFoH+z22wQFn
         sDXoRSpT+UHHCyd04cqWq2YQR8mqy/8DTSf1Ipj7B78Yn2s3V2829mKQVJiWFnBmqwXV
         trN7SyynxDqTh0um1a7eD+FYhAUIGDDaJTDXaSFftFe3Fo5jGhELMjEBISEtyog85ord
         dgsiscQ7lBiWyMEqkApIZ2Wdcq2m+Efs9RaRYiG0jnXQ7KRVyR+yrnzu0CPM8sGy0wyR
         zoFAxUYKjxR1VFjPN1/OTFSMZQzVZRFA7vjIb4XeWFo0p9HaEfZv02CSiUowNQfF5b8l
         J3Yw==
X-Forwarded-Encrypted: i=1; AL+hErHjsc8k1GIkP0K1oBeDXaKeucxAEjHXJbY/q2mz7GrbBDaZqClc9IfO4hH8TyL1sMPp14ULXQhnKVmw/IZloQHLRw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFt2q/bZLnCITUr2KfhFupJYCi8NTwlKchrZuG425hbLDXHkrPa
	RVEKVkUQjImlAflWoEMh+dYD6KdEsQrvD7i8e5a+J4HcGRLQNPt/FcOxxmiwltaBij8=
X-Gm-Gg: AZFdTZctiQ6L5hEkgjaZ6jDrbWXzf9NxIFi6ZflhPoM3vJ1TQ0dtUlzHOrIf4IWldyi
	MMcVx/lDDOpv3ZzNci4cm2YWwHnnJQbLT5wXQePm6npMPRRChokggMjW5RvJ0gt34xYYBYB3uA4
	f/0RIIWE00zHcOioIiW9IPoTWNvoQbiJD7+LDSKkXQpS4DFV3qRta1GsHZjlnZIQTn4tEkveCy7
	/Hd3aVslyJodoMdiCBUBFUjN671zwJyW2OIstemGMjbK977z52bD/9WE2+1VgbdnNsQP+fqwqO9
	vbBfj04xw0b/O6ugAdvFKBlk/Tz+W91IR0v2Dqt3Jo6SwUTLC86IR9a7KPTp9m/qB/Sc1Giaq5d
	BZtgsfDm9lvb5RTTAcbmREPF1YS4vbzBCcZU8NiWWlvxcvlhiNqeotxBKyjyHyU85HMFHjtuGac
	CI+lhPYH/fB3a5mHm+EMfVtqbXwuxfMHkJDOteKr+twQWOV8YYuemL+ZB/wKZqX4pMQU6NQlngq
	1yClkruNL/Ktllt80d10TFmh/u4ADCKUfAwULxFg7o+4E0VHms7k7ruBkrPpdIZ5AVq6kliyUMa
	uv6Fj9tFR4fIY6UasyY4iXzYzLMOWwclpZvD/lEkMV0FaKlS6zijVAVSHzTL
X-Received: by 2002:a05:6000:4210:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4ed71b4aafamr1449042f8f.45.1797580044441;
        Thu, 17 Dec 2026 23:47:24 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6a1sm17971534f8f.23.2026.12.17.23.47.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 23:47:24 -0800 (PST)
Message-ID: <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
Date: Fri, 18 Dec 2026 09:47:22 +0200
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> probes colder than ~10 °C is untested). Give slot 7 the hot trip's
> hysteresis, and unused slots 0 K so their falling comparators do not
> wrap to the highest code. The thermal core has no callback for a
> changed hysteresis, so a new hysteresis of the hot trip takes effect
> the next time the thresholds are programmed.

The hysteresis of DT trips is read-only in sysfs (thermal_of only sets
THERMAL_TRIP_FLAG_RW_TEMP), so the last sentence doesn't apply here and
could go. Nit: FALL7 ends up at hot - hyst, the only falling comparator
inside the operating range. That's harmless today (INTEN bit 7 is clear,
and pending doesn't latch for disabled sources), but parking it like
slot 0 (hysteresis[7] = threshold[7]) would make every slot follow the
same rule, and would matter if bit 7 is ever set for THERM_TRIP.

cut

> RISE[0] enabled. If any threshold, hysteresis or interrupt-enable IPC
> fails, roll back via acpm_tmu_restore_hw_state() (clearing INTEN first

I wouldn't do the rollback:
1/ thermal_zone_set_trips returns void, the core does it at best effort.
There's no other driver doing a rollback.
2/ the core has already recorded the new window when .set_trips() fails,
so rolling back to the old one doesn't match the core either. If a
recovery is needed then it is better suited in the thermal core.
3/ firmware IPC failures are exceptional, I doubt retrying would fix
anything.
4/ it is unrelated to the storm, the threshold/inten path was already
partial on IPC failure before this series

I'd drop the rollback, has_hw_state, the INTEN-first ordering and the
threshold/hysteresis copies, and keep the v3 error handling

Cheers,
ta
