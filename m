Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586734;
	b=yyJTZ97eXR8xx7JMGHWVq3PHES4mzW9EsYrdyKtIaD94XPBDvst/r5wbA+hT9yp+yFHT
	 maU7ZkNo3aO4KqYZatZ5S2i3YrvRlGrq9OCb4csP4Mz8bK5mj/U0OX08qm8gGNKZlADFr
	 afRqsJZWKBx2HG7xxED22427CA7OG3zfAcBRWOlrntkzFpAPOQDG/k8IhLKgS3s1dSCY5
	 CX8fr9RAu/+uqChn+JbkJZUKyDXdaO/GWFt971p1SPsvRvmFfXJvJV6P4dfHksXXz/q1h
	 zdxmRY+vk/MRn/bQmiRGjU7ldtku0+O7pp0HsgkaavLW7V6e3NmV2V3Xp4cirZPMqEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5eBLxkJEqt6RQlx/cO2I4dk5Y7916rS0SdiMzGBndpA=;
	b=PpKvpd+yg64OV7gxbCFDBLZ1VfNyKCfQNH70DtT33xVFmV/xhFSL3GMruak3eJvbbnEg
	 kSzemJyTWnbt20kO+CqT4hpVWK0cE/Y0P1dFBPC1sQgmGbOzkcNnQ6gpYejG72dqNLytz
	 ybFQQ8deIhSWc/iMDFKx9e08e1WrsXWX15pXNfV3dGOr1/GnrWjTMXmI0pxPXx/MNnz/4
	 SPTZ2DNsmB8giVCyS2/Qh51u9ah8i0NSNexDKIjvWk48b1k4OeVmWi2VexjCGENfZ0YE3
	 liuRZ5a+A69qC0nXZ2vfiypiAws+U5rVRHpjeQRzbkiYevFIxDfckgd8jpzGv+kgIJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qqdd00rV;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66408606A32F
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 09:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66408606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qqdd00rV
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so13563285e9.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 01:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797586733; x=1798191533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5eBLxkJEqt6RQlx/cO2I4dk5Y7916rS0SdiMzGBndpA=;
        b=Qqdd00rVsaXnvySwEiWuk33jiEWXfYU2dJAng8TSUJbcc1pL4WPs1rPxVSZR13tQ+m
         IQ03Gjg82iLOZQdypzn2vz8/infPGMvOUCfT46g1q2pW38t9lQtunYIyUaLgJNQ1oG/f
         vp6Hgn8b1Foju9F9B2pFhicOCZkcaKycWSVOt7hkknasisWRDdCExSDyLcU0bbk1KaKD
         gjYlJE8nYKYGUM0qhHpao3HFhol6toVkBB7LIH04UFmU+i5auYr9HAnoXcHYEsm93CIw
         /Vjrr2tcDxoTthV43zHDo2ayZtQcujasx8yp5jkiTB78XXSWV407HEePh8B5CREW6C/x
         Mb8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586733; x=1798191533;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5eBLxkJEqt6RQlx/cO2I4dk5Y7916rS0SdiMzGBndpA=;
        b=xInhw6IJjIMqONa0TzoAeHEmf7wRi3kJUBKlJewFN2gdIh0lQBT4jeqGWg3/bx/Y26
         /eWdqeK1Zl1uTnhHL4WFqaBkXRiKLzLd+RJX0GoaJmXaoUAcveJiBzaZMVr1mY+2EpjX
         rGET97ht2J+5+ydr58N5vRw5wd+ZPugALtbZ4RAtMrvi6PfuNj672TQi1dX9+RsNacLU
         aGV4kKQ25mnrCHYLmBE9TZPGTUCbmBwK57x86NQ/3Zw7Lc/jYP5Ek01eO2C1lfJNW+cP
         sHVUbpRQwWCwF0VKDyBXFFtGTEp7F3Wj5bXnH06XEPl1e4+0WXnh4UMTQYfoPqPtPvFq
         BRxA==
X-Forwarded-Encrypted: i=1; AL+hErGjLr3tIphuqt5irlG8A1kSUxG1kZNErEI0JQxfMiqE4YXxWPIPNnDStA8ggdy+sR1EK+PfCb2Ya9HDwNqZCwib1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBFo2pVhdQiBgxM5NF5zzeFv0lC1cywjoQc0eYe+vxSPsninqt
	05G+QjQiN7Ol782DslJ8LD1Tt4/IWeLa03797uPovgyOmt/FT144dR9WhdFKA+0Buio=
X-Gm-Gg: AZFdTZffQRr3v4l2F3SEsGRq+Tdt/F6FDCETIP+utYLOaqiyebayAdw6RcG2lmqgFy3
	Ac699+k4Lb0WD9b8fQPHELCK33vW6MBZJ3Tkkfh0mMXRcWmfPNUNBAqZ0xtwuFOzoaarDeXcK0H
	AlkPy2xPpSsezJH+PlSMuINrymPTcfDGx7nQmiCfAfQwxcsIKDQNhuc0Lad+CgBmNrd3e4PtzZa
	DvPtUB6toj3c2m3ooJynL4UEroKuSikfv9geUsaW8BkfpHQvn2fR0a8eHj1CwyfZbYeqTQPM2NF
	VcUAjmAQ9wDzaDCvX0q9kpJtaYRQCmskPaq5vk61HIVxEu6v4OXX+a8kheVrBYcLanpuYD8sZ2p
	qTkzzGAImKYckGpqDTCUpsslZOrJinafUBrmpuDBy8iVJV2emqMsEt4Chu2OEsmsmbTyCsFHuXb
	aoNJMgjMjq9plskAemo42POGkBDm9qYEbF9P9nByapGahMSQVJb5bskCaLpy3843uHsSDvnpyG6
	nAuZaeJ7VR3peuGsi1R0rKZYXbflCps4sZGUi87pja2fVJvkPpnPpwlWKDq9zNP6RYoNqVMsCGm
	zt7LkqN7iqEzPGT/zZXasbJcn98ut6O5N0aEZVMdjCn7NyLnee/Y2zQzpBFK
X-Received: by 2002:a05:600c:83c8:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd9e0efe8emr75484255e9.11.1797586732792;
        Fri, 18 Dec 2026 01:38:52 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm282535875e9.9.2026.12.18.01.38.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:38:52 -0800 (PST)
Message-ID: <ac7bddf8-e57c-4e2a-a4e5-0d7db5906520@linaro.org>
Date: Fri, 18 Dec 2026 11:38:50 +0200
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
Subject: Re: [PATCH v4 7/7] thermal/drivers/samsung: acpm-tmu: honour low if
 unpolled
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
 <20261215-b4-acpm-tmu-irq-storm-v4-7-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-7-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Arm FALL[0] only if low >= 0 and the zone is not polled
> (next.unpolled = !thermal_zone_is_polled(tz)). Store fall_low inside
> struct acpm_tmu_hw_state (-INT_MAX while parked) so the rollback path in
> acpm_tmu_update_thresholds() keeps it synchronized with the programmed
> hysteresis. Keep FALL[0] parked otherwise, which leaves behaviour under
> load unchanged.

With the rollback gone (see my reply to the previous patch), I'd
update sensor->hw from next even when an IPC fails. The core has
already recorded the new window by then, and the IRQ filter should
compare against it: otherwise a failed set_interrupt_enable() after
FALL[0] was armed leaves fall_low at -INT_MAX in the cache, and the
cooling that FALL[0] then reports gets dropped.

> - Earlier next-20261202 draft with counters added: 5 of 5 cool-downs
>   restored the window 1 K below FALL[0], and user-space thresholds gave
>   12-16 TMU interrupts/s while the zone stayed at 44-46 °C (1079 of
>   1090 were dropped FALL[0]), each costing one READ_TEMP.
Correctness beats silence :). It's probably acceptable. An alternative
is to have a driver "soft poll". While unpolled with low >= 0, a delayed
worker calls thermal_zone_device_update() every P ms instead of arming
FALL[0]. Do you think it is worth it?

Cheers,
ta
