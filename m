Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531378;
	b=h7YCqD+J8/dnzoDsHwfI1d5EwsrqqnQ+Z44AjalBUuoPfZJOR2m+jJYt9Yf1lHbMHNAd
	 OrvyXPZt+WHxw+0AyrcZmBtFhoZBnLtseFf1c09WvGrt7r817XM3refqbarrbsuAWQM3q
	 DV480QRz5JyNPJ0Ju9yuXg06DVm22Aa3Kl2mY/pVIkKSEPe7AfcoCMa05YupEa/P+yU9Z
	 PGoH8qkCZntCv2GTmMCDBWQ/ti/QBS3uiqWulAbLCKCnd1nHcXlB68zjjz6CavWpnCWYG
	 Pq47W8rlhsz2+XsDExNeA1Sm4A+3SwyOv1KM5TNXV1VXCygGZo/wvxWU9JzbU0cNFkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=fmvFGaBE/VcuBw8zziiVoOX/LVkCiH0n983U/XN2T8Q=;
	b=NFd5AMk9pZmm13WwMc9T6+gRL9mNXyZ02DCH7ud719pX1IC60Pg6E/bHQsfEzFhaanVx
	 uT2Oj0iSN0weje9YuVs8NY8laSbj51xifhIc9+5O1j2/lzrefBEvX0N1wCkPa2jbvrqYA
	 A/L2RnjqthiAfpteL0bRjil428QRw8PxfDeLigt9WdWIpbOfAlBIXCd1Xo2DO7nPyUrIj
	 tGA1O1qC9Ek9kSKxLDaw07SD70+MagGhdNsHAiV34hC6PlZvi8ON5ypI3wk6Ydhv3DOin
	 OEawlIaWDA5yPWbyBElRCm4yp4ZNy0aGRkP0Ua6fIA5u9oKKQJXSU0FRKx+E4Hpk1GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hUjIzKua;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DFA606A329
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 18:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43DFA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hUjIzKua
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so669180f8f.1
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 10:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797531377; x=1798136177; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fmvFGaBE/VcuBw8zziiVoOX/LVkCiH0n983U/XN2T8Q=;
        b=hUjIzKuabglaJOOYIn4/hUTDzwD+UKjF8ZJK4qCGUaV/QtJ8++h0L/9mQfRc4771V2
         jHhKfglOnDVnr+ISrHHtSagIlcBNSOCkFgmHRg5iJ9+GyoI05boYTOMMNorHj5DiAJ2w
         eeCc6G2HauA43HY/GmmYcokuYIgurVCdD8OmHXVKe2QqJAQdHB6dz/RQAwwurIZsOoff
         F1gjSkCguFru8Ip0Uxxq1gOuj+HaurRrnpvQb8QdfFnyQNUqHKZkF8dX31CpPLR7gMsY
         YbgbyqATViQNZp6GgopbBAoTR7lF1HThDSkeiQNDKTusabkMLkwAFK3s9NpYPYLBDyls
         bb7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531377; x=1798136177;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fmvFGaBE/VcuBw8zziiVoOX/LVkCiH0n983U/XN2T8Q=;
        b=Lju6IzZ3qbFiyeqrx835NJgR34KqNnf6UCylYF/Ocwkc2E0zmhtYqhosDXCgH9dZW4
         y91vXbHxRrjqFv7EhVuj0mSnhsyaD3FlFmKlAwTlIhOnUwH/dew0zuH0xW4xE1+gwZZY
         oJJV93XMVfFOiVdXW7xDF+BWuq9/mZ8N22C9aePS3m3l5wbaQAxoSSGqQ9Ep+Dd7yhCo
         kjF9RadBc6IFdU6tY17iD/SWJrpGIAwOXuAca4wcz5gogPOzuBmuNJVRKBJc2rMGsrl1
         4cNIfYYd1JC+4BYKewxKzxNdNPK8f0u4631e4SJM3AYwV/MahiFpTHYobsjzz3lTyAse
         hMhg==
X-Forwarded-Encrypted: i=1; AL+hErGa5igT5USeSieyuJTn2129pcGWqrGX0AXq1MnZoI8+aAHR9zKpstk6fxBhO3ZbLTSAySQQ7vSHCweKBdmwSi+7oQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGB6Yb4A8vKymEV/1iVFPlRy5TmGYdhPXqa98/gMyQ0FpCMRIfi
	FPkTjJX7G/+CGwglzqi/ImLc78zi94y1oml9oHAg2/dSE9RYfQIrjL0zGynma9xn+kM=
X-Gm-Gg: AZFdTZei/Xg4QJVQg7sb4m7rIlb87Nfi123xPUIChxrZ21u15ie4rzENJ9hd915LDtM
	9f4PcV9N5dJzBE4hcT6unwymxUAiGh9Ed4043nAzFXPvFxv0utvyujACcUxlMnkocm9JVU1e+MO
	7j3cO2Q+6W5dscyEDzbKp+NAFd5ooMx5lTXGbsy96KZ6oESDEIkEYQyzl18KDprvexG8xKQtUX2
	O3mZlTytw8YW6ZGG2rYhCFQZEJHJ9lcNditx5+gwUPNx/LKid/MMI1yAmoZFvTm97LY0vzC3qmP
	ycGKL73XUv+O17QYEdt4tiHUEibPVBpjC6GjxVm6z3SlJt+8dNZ3Hv5CrcnvnIuwqVEmPJtsXF8
	gh1uTBiVjdU4XUQHYY0/Mae1JzOzlmU+rHs3k+YNMDWlnkVJYMxhkapP7/W+BS3vL9Feykg0jqd
	UpD/XHv8EdOTxDs1wyMxnH6ukfZmrlq1xb1HU4RDzYhT7usRvcHjoXxz97UhyeDiAjui2x0rfEb
	dh7DbNNgk3lApDvG8AqtHWLFIaQ2EfNnV3deMmkAVfVOtzxJH0F9jVVVjE1Mvfh+mvqDT9yccB7
	El5Am44m/Qj3WUFd84mGBX6v55ZyX0IsYIAmfG2w/B1+72ZfbcKCDyI=
X-Received: by 2002:a05:6000:2012:b0:4e1:af87:644e with SMTP id ffacd0b85a97d-4ec1a883bc5mr4921030f8f.1.1797531376644;
        Thu, 17 Dec 2026 10:16:16 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm14128589f8f.41.2026.12.17.10.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:16:16 -0800 (PST)
Message-ID: <5aa613dc64c9086d37faef1380fd03c321a2ba9e.camel@linaro.org>
Subject: Re: [PATCH v4 5/7] thermal/drivers/samsung: acpm-tmu: OR pending
 bits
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
	linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 18:16:55 +0000
In-Reply-To: <e2b7bf5b-1abe-4625-a574-c2dd7e51df40@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
	 <e2b7bf5b-1abe-4625-a574-c2dd7e51df40@linaro.org>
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

On Wed, 2026-12-16 at 13:43 +0200, Tudor Ambarus wrote:
> > -static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
> > +static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
>
> nit: now that it returns the bits, acpm_tmu_get_and_clear_pending_irq()
> would say so

Good point, I've renamed it to acpm_tmu_get_and_clear_pending_irq() for v5.

> >      ret =3D ops->clear_tz_irq(priv->handle, priv->mbox_chan_id,
> >                  sensor->group->id);
> > @@ -450,10 +447,10 @@ static bool acpm_tmu_clear_pending_irq(struct acp=
m_tmu_sensor *sensor)
> >          dev_err_ratelimited(priv->dev,
> >                      "Sensor %u: failed to clear IRQ (%d)\n",
> >                      sensor->group->id, ret);
> > -        return false;
> > +        return 0;
>
> nit: if the clear fails, the bits are still pending, but returning 0
> makes the handler return IRQ_NONE. The level IRQ refires and retries,
> which is fine for a one-off failure, but repeated failures get the
> line disabled as spurious.

Right =E2=80=94 that preserves the existing `return false` behaviour, and f=
or a
level-triggered interrupt (IRQ_TYPE_LEVEL_HIGH) I think it is what we
want here: a transient clear failure refires and recovers, whereas if
ACPM permanently fails to clear the interrupt, returning IRQ_HANDLED
would defeat the spurious-IRQ detector and leave the threaded handler
spinning forever.

> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Collected for v5, thank you!

Cheers,
Andre'
