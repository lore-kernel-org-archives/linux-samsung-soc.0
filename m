Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356631;
	b=QrW+2Nu1nNhwqocH7wJZMlheevFafjaqEP7j/txvQ0cVDV46vf2C7piZ/ACohwWiy371
	 0+qNQsvjHi3maqldONFr2H9KpZOXgoOJM/Hn25r1k2XDbRcS5aiulFJGIMApNTE3i1suZ
	 SsK+fI0fFyHaVbqkX7NihQV8Y2uDnKaqM9vKJMXQo3GbO5kZAYX0D6PYa9uMDuei/0Z8Y
	 nD7hxY5p+JLMvfnPdWSr2MCg/L4dHYSFJse6GF3te99A3dKe8rspDPimSCo0zxIADRRU1
	 CqSSF/cJ1vSleGz+3Uu1hLDOZY2B9jFEqwOlA7AYoTT3FjK00kg4u82tDxU5XwnLxtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=5Xbh71TpOZzfmquz01eeL0BhjNGgVHS1xqzXIlCI1KU=;
	b=n6JBG/60ARPsT4uYQnWZVTtXlcOAI8iDKp+3GsQxGaTe7vD98RK5ulH2CB5qmD6q9llf
	 RVcXIkDDKH8UZGSSRfwnXy6UwvhUTu0c/CDMh82agoVB2L/Rr4Fm9ZidaRGFVU+Du1dg9
	 zafZq5HMHlsudon0ebyhNoZ7DwYe0KEKHBuzFV52gUUZ5kq+IPdTCeksQ0HipYhIGFYZ/
	 Ba8saeVVfumYPZ7zcmU9SCa1LpyO6HlSM9JhqmadeVF1cgc3o8D92NhSmSuFa/XKKtTV+
	 1yBZSyhFuoYtaFNZQrXJLgfjG+us9OOWBiGCBI2RCu210fCi8ftYLdvXNDvoo3TRFcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qkT2awlC;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917AE606A33C
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 17:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 917AE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qkT2awlC
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so7259435e9.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 09:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797356625; x=1797961425; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5Xbh71TpOZzfmquz01eeL0BhjNGgVHS1xqzXIlCI1KU=;
        b=qkT2awlCX+gAhEv8wZBhQwYoHNmdxFIClRQWGNSh3wdVhzoYLo9BqQKrw8H6sTcF+T
         2Azc2Ka08A/lEmPynmh88t0BApkPrpbMU5BJ/m8ou/RwhnUruBhma4hDDcH2W0ahQ/iP
         aMDOQfLYTN8hCdpAJJP8Mw2KH2jTI0HeweLas9qSvIxD/2mh0kJfZTQJt/f9jNFrKyCy
         IowR30DOXPm/6g1L31uoKlU2ndJ5qhBBm2FdZ+jcDXpGaNAIY0ipI72mjmg16BVY2b8g
         qCRE5aM1PrHU/Daj/kivPA6mSZ6QXyJnVMLj4K4pr+jgo+bOZxNKQ9xWRMZyT9vWLxkf
         uqUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356625; x=1797961425;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Xbh71TpOZzfmquz01eeL0BhjNGgVHS1xqzXIlCI1KU=;
        b=dDCg8QLy3IFRbuN25mBoCWbbWA+L6wjtWN+TKRAY4Xbc/bxq0QJFA0ISuZaVRO0kZ3
         +XaszvUWOh7Efi2NDNva7Ftukem6FJXjdHRMnGgjB7ebdw3AxdTninjy+On8Y2CAWbhS
         o2lbJUW1cW1P5/4vL1l/CaJBiCE/hGAy5UJ4ovOYYbVMc23kIEiAgJBWBSXLBGs21svV
         hNuZvxH37W2mKTF+9w9GFZblsFPVKwBPozRwZhPi2GwMJQrKgeo8EOzkyKXBY3hVZFih
         9/GT3RO72M29YNuk9IKiasvTZVR5KAla0fwQ7vcHtClUJAKRSaZvQvW4bRfV8MS+9ELl
         EI0Q==
X-Forwarded-Encrypted: i=1; AL+hErF0vnJBOGraDufhmvQPd+G0mS+4OqZn/EHP2P7IxRqbPloLZkwuU2NVyKVAQm6QDh46cgMVofSvOwU3LtOkTC4YAg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGqsnlnqhvGf6CixR2Lkq7gaMCVj9NAxfwrm3KYoIcscqMqwB9E
	BLQIXOOuajNmYLOcVZxKZ8QgTESwz9Rl4dJoANCJub6Z1iMKiN06LUH+6M7ZGxYem6o=
X-Gm-Gg: AZFdTZcV3VsIzj9lTYZx2YI4KVz5jLDBGKE4EOiJXh0x8BFaDFot0JaIDZRc02+PI1O
	6+n/aS1xHgLnauyzEP/ddNr60+QmsWftf1FhaVlSCXQ641ZUhMAgu1QtJgnVxxXL648K1+GduuP
	MwIdkkUCVCP4VokW4lsfrB7G4feWKHX4bpSl9FOw866A2nuN41BFWeVbHuRRU2i6YwsSMfRjHcY
	i/DGTR1Zy9ADoRGdwJCYgybyRnGOFclEeCcwn3m/6z97JNAiEpSD6JRR+J9ZwZDYZSQbK6vVi5L
	Li5whZ/pi0hrAB4U9VPd47gA5ERrF9TY4kA/sHHNtAhr7jvCwGDh2oAfL7irNay7HrcxBDGvGUT
	TtAT+sgt+mvkPj8wwPmDxfiwFsccUiTo642zijjsOZssBlMCfQTRFoD2gcl1GSTnV6PR2ztLzhH
	b2FNmM+hlBjXF3cvkHCqd8z615wsgxKhg4Qmv/Kv9k353UZ9VBp2+uwmp5/Gl+xxyYF0lnU9PZ/
	wQNtrjEjC42CpF7oBEXRQdDOHFDMNAuBYziR8y8vtCF4kwyGRH4QCLSebCpH+S/xP+N9KU27cN2
	RlNATEOyTd9fWTisE8WKHsel+RgDhGm3bIhJjjOQXC51xjH0icq72Fc=
X-Received: by 2002:a05:600c:540f:b0:4bd:46dd:e650 with SMTP id 5b1f17b1804b1-4bd46dde6f3mr157213125e9.1.1797356625059;
        Tue, 15 Dec 2026 09:43:45 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm65675455e9.1.2026.12.15.09.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:43:44 -0800 (PST)
Message-ID: <a619809a450218bd8119e0db2d11b83817764e52.camel@linaro.org>
Subject: Re: [PATCH v4 2/7] firmware: samsung: acpm: add TMU set_hysteresis
 op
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
Date: Tue, 15 Dec 2026 17:44:20 +0000
In-Reply-To: <ec68bad8-6c04-41bb-a7e7-b7e3d620248b@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-2-46402d9fa4d8@linaro.org>
	 <ec68bad8-6c04-41bb-a7e7-b7e3d620248b@linaro.org>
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

On Tue, 2026-12-15 at 15:41 +0200, Tudor Ambarus wrote:
>=20
>=20
> On 12/15/26 2:57 PM, Andr=C3=A9 Draszik wrote:
> > +static int acpm_tmu_set_data(struct acpm_handle *handle,
> > +			=C2=A0=C2=A0=C2=A0=C2=A0 unsigned int acpm_chan_id, u8 type, u8 tz,
> > +			=C2=A0=C2=A0=C2=A0=C2=A0 const u8 *data, size_t len)
>=20
> nit: const u8 data[8] would match the ops prototypes.

Updated in v5.

>=20
> Fine by me to go via the thermal tree, but I guess it's
> Krzysztof to decide:
>=20
> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Thanks,
Andre'
